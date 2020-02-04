From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: install completions
Date: Tue, 04 Feb 2020 15:04:30 +0000
Message-ID: <79062.rc374724412@nixpkgs.nixlore.dev>
In-Reply-To: <79062.patch.08dc02a07b52@nixpkgs.nixlore.dev>
References: <79062@nixpkgs.nixlore.dev> <79062.patch.08dc02a07b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79062#discussion_r374724412
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
> @@ -19,6 +19,9 @@ buildGoPackage rec {
>  
>    postInstall = ''
>      install -D -m644 $src/rclone.1 $man/share/man/man1/rclone.1
> +    mkdir -p $bin/share/zsh/site-functions/ $bin/share/bash-completion/completions/
> +    $NIX_BUILD_TOP/go/bin/rclone genautocomplete zsh $bin/share/zsh/site-functions/_rclone

This has the same issue with cross-compilation. `$NIX_BUILD_TOP/go/bin/rclone` is compiled for the host platform and wouldn't run on the build platform. Building ` pkgsCross.aarch64-multiplatform.rclone` produces this error:

```
/nix/store/7hqfwijjqda0p0ppdhm0b6i3xg5blgnr-stdenv-linux/setup: line 83: /build/go/bin/rclone: cannot execute binary file: Exec format error
```
I think you should conditionally use `buildPackages.rclone` if `stdenv.buildPlatform  != stdenv.hostPlatform` like in the earlier suggested changes. For reference, note the similar code in `pkgs/shells/zsh/default.nix` for generating autocomplete files in a cross-compatible way.

You can test with `nix-build . -A pkgsCross.aarch64-multiplatform.rclone`--which doesn't take too long since most dependencies are already in the cache.
