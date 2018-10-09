From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg1compat: fix compatibility with gnupg20
Date: Tue, 09 Oct 2018 12:34:35 +0000
Message-ID: <47977.rc223680240@nixpkgs.nixlore.dev>
In-Reply-To: <47977.rc223674821@nixpkgs.nixlore.dev>
References: <47977@nixpkgs.nixlore.dev> <47977.rc223674821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47977#discussion_r223680240
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/1compat.nix b/pkgs/tools/security/gnupg/1compat.nix
> @@ -4,14 +4,22 @@ stdenv.mkDerivation {
> [...]
> +    ln -s "${gnupg}/bin/"* $out/bin
> +
> +    # Add symlinks for any executables that end in 2 and lack any non-*2 version
> +    for f in $out/bin/*2; do
> +      [[ -x $f ]] || continue # ignore failed globs and non-executable files
> +      [[ -e ''${f%2} ]] && continue # ignore commands that already have non-*2 versions
> +      ln -s -- "''${f##*/}" "''${f%2}"
> +    done

I don't have particular reason to expect others, but the intent is rolling with whatever changes take place in the upstream packages without needing to maintain code that explicitly tests for individual binaries; if a new executable with a `2` suffix shows up in a gnupg package we could potentially be instructed to wrap in the future, with my user hat on, I would expect that to be symlinked as well.

(But then, as a counterargument, the gpg 1.x series is no longer undergoing development, so there shouldn't be new binaries added there, so the set of links potentially needed for *compatibility* is bounded, and could well be hardcoded).

So... I can see two sides here. If as a reviewer you want to direct a rewrite with more explicit code, I'm happy to do that.
