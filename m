From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/wrapper.nix: Don't try to wrap pyc files
Date: Mon, 01 May 2017 20:59:26 +0000
Message-ID: <25184.rc114200613@nixpkgs.nixlore.dev>
In-Reply-To: <25184.patch.a190c372f4c2@nixpkgs.nixlore.dev>
References: <25184@nixpkgs.nixlore.dev> <25184.patch.a190c372f4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25184#discussion_r114200613
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -23,17 +23,29 @@ let
> [...]
> +      # The "wrapped wrappers" will not function correctly, since they might
> +      # immediately set PYTHONHOME to be something else.
> +      srcstores=(${stdenv.lib.concatStringsSep " " paths})
> +      for srcstore in "''${srcstores[@]}"; do
> +        if [[ -d "$srcstore"/bin ]]; then
> +          find "$srcstore"/bin -type f -executable -print0 \
> +          | while IFS= read -d "" srcfile; do
> +            dstfile="$out/bin/$(basename $srcfile)"

this would create collisions, if `"$srcstore"/bin/foo/bar` and `"$srcstore"/bin/bar` exists
