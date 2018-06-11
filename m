From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trash-cli: enable darwin build
Date: Mon, 11 Jun 2018 16:00:37 +0000
Message-ID: <41847.rc194457205@nixpkgs.nixlore.dev>
In-Reply-To: <41847.rc194453743@nixpkgs.nixlore.dev>
References: <41847@nixpkgs.nixlore.dev> <41847.rc194453743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41847#discussion_r194457205
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trash-cli/default.nix b/pkgs/tools/misc/trash-cli/default.nix
> @@ -19,7 +17,8 @@ python3Packages.buildPythonApplication rec {
>      (substituteAll {
>        src = ./nix-paths.patch;
>        df = "${coreutils}/bin/df";
> -      libc = "${stdenv.cc.libc.out}/lib/libc.so.6";
> +      libc = let ext = if stdenv.isDarwin then ".dylib" else ".so.6";

Thanks for suggestion. I replaced this line with
```
libc = "${stdenv.cc.libc}/lib/libc${stdenv.hostPlatform.extensions.sharedLibrary}";
```
and the build failed with
```
OSError: /nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib/libc.so: invalid ELF header
```
on Linux. `.6` seems to be necessary.
