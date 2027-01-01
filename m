From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: fix cross-musl build and avoid leaking build bash, add maintainer
Date: Fri, 01 Jan 2027 21:51:50 +0000
Message-ID: <593013.rc5119090656@nixpkgs.nixlore.dev>
In-Reply-To: <593013.rc5117634632@nixpkgs.nixlore.dev>
References: <593013@nixpkgs.nixlore.dev> <593013.rc5117634632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593013#discussion_r5119090656
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101215150.W-3lfUYXvQyNeW4ejq_LzszOYlao-3ww56ZFBNQRAkc@z>

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -326,6 +328,9 @@ stdenv.mkDerivation rec {
>  
>      patchShebangs $out/lib/grub/*/modinfo.sh
>      sed -i $out/lib/grub/*/modinfo.sh -e "/grub_target_cppflags=/ s|'.*'|' '|"
> +  ''
> +  + lib.optionalString (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) ''
> +    sed -i "1s|^#!.*|#!${runtimeShell}|" $out/lib/grub/*/modinfo.sh

I originally put the `sed` in `postInstall` because I saw the existing `patchShebangs $out/lib/grub/*/modinfo.sh` there and just added it right below without checking how `modinfo.sh` was generated.

Checking the source now, I missed that `grub-core/modinfo.sh.in` uses `#!@BUILD_SHEBANG@` directly, and that the existing `patchShebangs` call was already a no-op (`modinfo.sh` is installed as non-executable `platform_DATA`, and `BUILD_SHEBANG` already expands to a `/nix/store` path). You're also right about `BUILD_SHEBANG` itself: it's used by `genmod.sh.in`, `gensyminfo.sh.in`, and the tests, so changing it globally would break cross builds.

Thanks for catching this! I'll move the substitution into `postPatch` and remove the redundant `patchShebangs` line.
