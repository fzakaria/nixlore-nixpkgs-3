From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix the error of making symlink in setupCompilerEnvironmentPhase.
Date: Tue, 05 May 2020 16:17:08 +0000
Message-ID: <84985.rc420234659@nixpkgs.nixlore.dev>
In-Reply-To: <84985.patch.e78bfb53f36f@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev> <84985.patch.e78bfb53f36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985#discussion_r420234659
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -383,11 +383,38 @@ stdenv.mkDerivation ({
> [...]
> +    # $packageConfDir has conf files for each haskell package this package uses.
> +    # There are the links of shared libraries in dynamic-library-dirs of $packageConfDir.
> +    # The links are duplicated in some haskell packages.
> +    makeDynamicLinks () {
> +      for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
> +        for lib in "$d/"*.{dylib,so} ; do
> +          # When '*.{dylib,so}' does not match anything, '*.{dylib,so}' becomes '*.dylib or *.so' including '*'
> +          # [ -f "$lib" ] checks if the matched path is available.

You can use `shopt -s nullglob` to prevent this from happening and needing this condition
