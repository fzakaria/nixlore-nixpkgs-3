From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix the error of making symlink in setupCompilerEnvironmentPhase.
Date: Sat, 11 Apr 2020 17:39:12 +0000
Message-ID: <84985.rc407090151@nixpkgs.nixlore.dev>
In-Reply-To: <84985.rc407058998@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev> <84985.rc407058998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985#discussion_r407090151
X-GitHub-Login: junjihashimoto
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

Ok. Sorry for bothering you.

https://github.com/hasktorch/hasktorch/runs/578941364?check_suite_focus=true
This version using makeDynamicLinks fails.

https://github.com/hasktorch/hasktorch/runs/541868184
The test using `ln -sf` passes.

I seem to misunderstand the problem.
