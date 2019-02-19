From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Tue, 19 Feb 2019 22:07:34 +0000
Message-ID: <55422.rc258250744@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc257514112@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc257514112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r258250744
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    "-Djsoncpp_DIR=${jsoncpp}/lib/cmake/jsoncpp"
> +    "-Dethash_DIR=${ethash}/lib"
> +    "-DCLI11_DIR=${cli11}"
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    cli11

```
CMake Error at ethminer/CMakeLists.txt:17 (find_package):
  Could not find a package configuration file provided by "CLI11" with any of
  the following names:

    CLI11Config.cmake
    cli11-config.cmake

  Add the installation prefix of "CLI11" to CMAKE_PREFIX_PATH or set
  "CLI11_DIR" to a directory containing one of the above files.  If "CLI11"
  provides a separate development package or SDK, be sure it has been
  installed.
```
without it, i get this error
