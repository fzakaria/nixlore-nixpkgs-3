From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: install missing libraries for nvprof
Date: Sun, 29 Mar 2020 18:27:53 +0000
Message-ID: <83291.rc399834890@nixpkgs.nixlore.dev>
In-Reply-To: <83291.patch.d2a6b1d55a91@nixpkgs.nixlore.dev>
References: <83291@nixpkgs.nixlore.dev> <83291.patch.d2a6b1d55a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83291#discussion_r399834890
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -135,6 +135,7 @@ stdenv.mkDerivation rec {
>      rm -f $out/lib64/libOpenCL*
>      ${lib.optionalString (lib.versionAtLeast version "10.1") ''
>        mv $out/lib64 $out/lib
> +      cp $out/extras/CUPTI/lib64/libcupti* $out/lib

```suggestion
      mv $out/extras/CUPTI/lib64/libcupti* $out/lib
```

Moving or copying usually doesn't really matter - the build directory is ephemeral. However, here it causes copies of the library to be created - while it could be symlinks:
```
lrwxrwxrwx 1 root root        16 Jan  1  1970 libcupti.so -> libcupti.so.10.2
lrwxrwxrwx 1 root root        19 Jan  1  1970 libcupti.so.10.2 -> libcupti.so.10.2.75
-r-xr-xr-x 1 root root   5785112 Jan  1  1970 libcupti.so.10.2.75
```
