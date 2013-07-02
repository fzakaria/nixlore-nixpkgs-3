From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libunique fails to build on stdenv-updates due to compiler version change
Date: Tue, 02 Jul 2013 04:23:56 +0000
Message-ID: <704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/704
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libunique doesn't build on the stdenv-updates branch.  Using git-bisect, I found the first bad commit was e9b30710, which changed the default gcc version from 4.7 to 4.8.

It looks like the error is a new compiler warning with -Werror:

```
uniquebackend-bacon.c: In function 'unique_backend_bacon_get_type':
/nix/store/bxbgbij5glhg0vjr0nkhj9smk5q1y84d-glib-2.34.3/include/glib-2.0/glib/gmacros.h:162:53: error: typedef '_GStaticAssertCompileTimeAssertion_0' locally defined but not   >  |used [-Werror=unused-local-typedefs]
 #define G_STATIC_ASSERT(expr) typedef char G_PASTE (_GStaticAssertCompileTimeAssertion_, __COUNTER__)[(expr) ? 1 : -1]
```

Full nix-build stderr: https://gist.github.com/falsifian/ac9fb70d2e5fa8e205e7

No newer version of libunique is available and its usage is "strongly discouraged".  I'm going to figure out which of my packages is using it and what the best solution is.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/704
