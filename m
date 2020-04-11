From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix the error of making symlink in setupCompilerEnvironmentPhase.
Date: Sat, 11 Apr 2020 12:36:31 +0000
Message-ID: <84985.rc407058998@nixpkgs.nixlore.dev>
In-Reply-To: <84985.patch.e78bfb53f36f@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev> <84985.patch.e78bfb53f36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985#discussion_r407058998
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -383,11 +383,29 @@ stdenv.mkDerivation ({
>        mv tmp "$d"
>      done
>  
> -    for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
> -      for lib in "$d/"*.{dylib,so}; do
> -        ln -s "$lib" "$dynamicLinksDir"
> +    makeDynamicLinks () {

@junjihashimoto Is there a reason for putting this in a function?

Also, could you add some more comments to this code?  It is not clear what it is doing or why it is needed.  (I know it didn't have any comments to start out with, but it would be nice to get some comments now, hopefully since you have a good idea of what it is doing.)
