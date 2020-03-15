From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Sun, 15 Mar 2020 18:15:29 +0000
Message-ID: <80528.c599245310@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-599245310
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With their latest version and this `preBuild`:

```
     sed -i 's,\(option(WITH_SHARED_LIBUV.*\)OFF,\1ON,' CMakeLists.txt
     sed -i 's,\(option(BUILD_MODULE.*\)ON,\1OFF,' CMakeLists.txt
     sed -i 's,\(option(BUILD_SHARED_LIBS.*\)OFF,\1ON,' CMakeLists.txt
     sed -i 's,\(option(BUILD_STATIC_LIBS.*\)OFF,\1ON,' CMakeLists.txt
```

The only error I get is:

```
CMake Error at cmake_install.cmake:61 (file):
  file cannot create directory: /var/empty/local/include/luv.  Maybe need
  administrative privileges.
```

Meaning the missing piece as of now is Luarocks support for cmake flags. I tried adding this ugly `sed` command to `preBuild`:

```
     sed -i 's,^option(BUILD_MODULE.*),\0\nset(CMAKE_INSTALL_PREFIX\, "${placeholder "out"}"),' CMakeLists.txt
```

So it'll result in an additional line in `CMakeLists.txt` with:

```
set(CMAKE_INSTALL_PREFIX, "/nix/store/12628ckdlcspf945vyj3ah9zpjadv19v-luajit-2.1.0-beta3-luv-1.34.2-2")
```

But that didn't change that default prefix error.
