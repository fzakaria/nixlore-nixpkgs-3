From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix the error of making symlink in setupCompilerEnvironmentPhase.
Date: Sun, 12 Apr 2020 02:11:36 +0000
Message-ID: <84985.rc407134459@nixpkgs.nixlore.dev>
In-Reply-To: <84985.patch.e78bfb53f36f@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev> <84985.patch.e78bfb53f36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985#discussion_r407134459
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -383,11 +383,38 @@ stdenv.mkDerivation ({
> [...]
> +            if [ -e "$linkPath" ]; then
> +              # link already exists! but maybe that's OK
> +              if [ ! -L "$linkPath" ] || [ "$(readlink -f "$linkPath")" != "$(readlink -f "$lib")" ]; then
> +                echo >&2 "error: failed to create symbolic link $linkPath: file exists"
> +                echo >&2 "       source link: $lib"
> +                echo >&2 "       source following link recursively: $(readlink -f "$lib")"
> +                echo >&2 "       existing link: $linkPath"
> +                echo >&2 "       existing following link recursively: $(readlink -f "$linkPath")"

@cdepillabout 
After all, the error in our build was that multiple libraries were using the same file name, but this PR improves the error message and makes debugging easier.
I apologize for the inconvenience.
