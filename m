From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sun, 21 Apr 2019 19:04:55 +0000
Message-ID: <55422.rc277178445@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc277177795@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc277177795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r277178445
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jsoncpp/default.nix b/pkgs/development/libraries/jsoncpp/default.nix
> @@ -36,13 +33,14 @@ stdenv.mkDerivation rec {
>    cmakeFlags = [
>      "-DBUILD_SHARED_LIBS=ON"
>      "-DBUILD_STATIC_LIBS=OFF"
> +    "-DJSONCPP_WITH_CMAKE_PACKAGE=ON"

this provides cmake support for the jsoncpp package, which fixes the following error:

```
CMake Error at CMakeLists.txt:64 (find_package):
  Could not find a package configuration file provided by "jsoncpp" with any
  of the following names:

    jsoncppConfig.cmake
    jsoncpp-config.cmake

  Add the installation prefix of "jsoncpp" to CMAKE_PREFIX_PATH or set
  "jsoncpp_DIR" to a directory containing one of the above files.  If
  "jsoncpp" provides a separate development package or SDK, be sure it has
  been installed.
```

https://github.com/NixOS/nixpkgs/pull/55422#issuecomment-463357390
