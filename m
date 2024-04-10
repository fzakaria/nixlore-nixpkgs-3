From: "apteryks" <apteryks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake can't find gdkconfig.h and glibconfig.h
Date: Wed, 10 Apr 2024 16:43:24 +0000
Message-ID: <71091.c2048022940@nixpkgs.nixlore.dev>
In-Reply-To: <71091@nixpkgs.nixlore.dev>
References: <71091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71091#issuecomment-2048022940
X-GitHub-Login: apteryks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could make it work by specifying some extra CMAKE_PREFIX_PATH, like so:
```scheme
        ;; Help CMake's FindGTK2.cmake, which doesn't look under lib/include
        ;; for the glibconfig.h and gdkconfig.h headers, among other problems,
        ;; which causes GTK2_INCLUDE_DIRS to be empty.
        #~(list (string-append "-DCMAKE_PREFIX_PATH="
                               #$(this-package-input "gtk+") "/lib/;"
                               #$(this-package-input "glib") "/lib"))
```

Which means that FindGTK2.cmake already mostly works, and would simply need to be modified like this:
```
1 file changed, 3 insertions(+)
Modules/FindGTK2.cmake | 3 +++

modified   Modules/FindGTK2.cmake
@@ -285,6 +285,9 @@ function(_GTK2_FIND_INCLUDE_DIR _var _hdr)
     foreach(_d ${_gtk_packages})
         list(APPEND _suffixes ${_d})
         list(APPEND _suffixes ${_d}/include) # for /usr/lib/gtk-2.0/include
+        # Guix does not add lib/ to the CMAKE_PREFIX_PATH, so manually do so here.
+        list(APPEND _suffixes lib/${_d})
+        list(APPEND _suffixes lib/${_d}/include)
     endforeach()
 
     if(GTK2_DEBUG)

```

Alternatively, the CMAKE_PREFIX_PATH search path in Guix could be modified to not only include the root installation prefix of all packages but also their $prefix/lib directory.
