From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Mon, 18 Feb 2019 23:35:52 +0000
Message-ID: <55998.rc257851400@nixpkgs.nixlore.dev>
In-Reply-To: <55998.patch.64c958e9a4ca@nixpkgs.nixlore.dev>
References: <55998@nixpkgs.nixlore.dev> <55998.patch.64c958e9a4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55998#discussion_r257851400
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -1,199 +1,163 @@
> [...]
> +  buildPhase = ''
> +      cd dmd
> +      make -j$NIX_BUILD_CORES -f posix.mak INSTALL_DIR=$out BUILD=release ENABLE_RELEASE=1 PIC=1 HOST_DMD=ldmd2
> +      cd ../druntime
> +      make -j$NIX_BUILD_CORES -f posix.mak BUILD=release ENABLE_RELEASE=1 PIC=1 INSTALL_DIR=$out DMD=${pathToDmd}
> +      cd ../phobos
> +      echo ${tzdata}/share/zoneinfo/ > TZDatabaseDirFile
> +      echo ${curl.out}/lib/libcurl${curlExtension} > LibcurlPathFile

```suggestion
      echo ${curl.out}/lib/libcurl${stdenv.hostPlatform.extensions.sharedLibrary} > LibcurlPathFile
```
Please excuse my ignorance, but I don't know why you need ".4" before "dylib". If you really need it, you could replace echo with readlink:
```suggestion
      readlink ${curl.out}/lib/libcurl${stdenv.hostPlatform.extensions.sharedLibrary} > LibcurlPathFile
```
