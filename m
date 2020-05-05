From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix the error of making symlink in setupCompilerEnvironmentPhase.
Date: Tue, 05 May 2020 16:20:10 +0000
Message-ID: <84985.rc420236675@nixpkgs.nixlore.dev>
In-Reply-To: <84985.patch.e78bfb53f36f@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev> <84985.patch.e78bfb53f36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985#discussion_r420236675
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -383,11 +383,38 @@ stdenv.mkDerivation ({
> [...]
> +          # When '*.{dylib,so}' does not match anything, '*.{dylib,so}' becomes '*.dylib or *.so' including '*'
> +          # [ -f "$lib" ] checks if the matched path is available.
> +          if [ -f "$lib" ] ; then
> +            local linkPath="$dynamicLinksDir/$(basename "$lib")"
> +            if [ -e "$linkPath" ]; then
> +              # link already exists! but maybe that's OK
> +              if [ ! -L "$linkPath" ] || [ "$(readlink -f "$linkPath")" != "$(readlink -f "$lib")" ]; then
> +                echo >&2 "error: failed to create symbolic link $linkPath: file exists"

I suggest explicitly not making this error look like a standard file exists error, this only seems misleading. How about "Not attempting to link from \<x\> to \<y\> because \<reason\>" instead
