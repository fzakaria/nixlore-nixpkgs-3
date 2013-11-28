From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add robomongo, a GUI for exploring mongodb data and building queries.
Date: Thu, 28 Nov 2013 22:18:27 +0000
Message-ID: <1276.c29487417@nixpkgs.nixlore.dev>
In-Reply-To: <1276@nixpkgs.nixlore.dev>
References: <1276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1276#issuecomment-29487417
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know anything about the #include QCleanlooksStyle issue, sorry.

But I do know that explicitly passing `-DCMAKE_BUILD_TYPE=Release` to cmake is not necessary, because nix is doing it already. From the build log (see the duplicated arguments):

```
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_PREFIX=/nix/store/z16z0i0agng4hkvbjsrshjijn9yifric-robomongo-0.8.3 -DCMAKE_BUILD_TYPE=Release
```

Also, if you remove that misplaced '}' from CMakeLists.txt I'm pretty sure you can remove the custom installPhase. Here is a hand written patch:

```
-IF(NOT CMAKE_INSTALL_PREFIX})
+IF(NOT CMAKE_INSTALL_PREFIX)
    SET(CMAKE_INSTALL_PREFIX "${CMAKE_BINARY_DIR}/install")
ENDIF()
```
