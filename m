From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/wrapper.nix: Don't try to wrap pyc files
Date: Wed, 03 May 2017 18:19:22 +0000
Message-ID: <25184.rc114616981@nixpkgs.nixlore.dev>
In-Reply-To: <25184.rc114200613@nixpkgs.nixlore.dev>
References: <25184@nixpkgs.nixlore.dev> <25184.rc114200613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25184#discussion_r114616981
X-GitHub-Login: ahmedtd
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

Good catch!
