From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg1compat: fix compatibility with gnupg20
Date: Tue, 09 Oct 2018 12:16:54 +0000
Message-ID: <47977.rc223674821@nixpkgs.nixlore.dev>
In-Reply-To: <47977.patch.1e2371429647@nixpkgs.nixlore.dev>
References: <47977@nixpkgs.nixlore.dev> <47977.patch.1e2371429647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47977#discussion_r223674821
X-GitHub-Login: lsix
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

Do you expect other binaries to be symlinked other than `gpg` and `gpgv`?

If no, symlinking them explicitly could be a more convenient to read I think, but what you propose is valid too.
