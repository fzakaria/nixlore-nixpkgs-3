From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix: Darwin (OSX) doesn't have util-linux
Date: Sun, 19 Feb 2017 04:21:36 +0000
Message-ID: <22973.rc101908473@nixpkgs.nixlore.dev>
In-Reply-To: <22973.patch.a8528bc5ed2c@nixpkgs.nixlore.dev>
References: <22973@nixpkgs.nixlore.dev> <22973.patch.a8528bc5ed2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22973#discussion_r101908473
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
> @@ -20,9 +20,10 @@ stdenv.mkDerivation rec {
>    };
>  
>    configureFlags = [
> -    "--enable-elf-shlibs" "--enable-symlink-install" "--enable-relative-symlinks"
> +    (if stdenv.isLinux then "--enable-elf-shlibs" "--enable-symlink-install" "--enable-relative-symlinks"

This doesn't look right.
You have
```nix
[ (if x then "a" "b" "c" else "d") ]
```
It should rather be
```nix
if x then [ "a" "b" "c" ] else [ "d" ]
```
