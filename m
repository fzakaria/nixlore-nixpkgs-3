From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q-text-as-data: 2.0.19 -> 3.1.6
Date: Sun, 27 Dec 2026 18:52:50 +0000
Message-ID: <608045.rc5067925823@nixpkgs.nixlore.dev>
In-Reply-To: <608045.rc5067823725@nixpkgs.nixlore.dev>
References: <608045@nixpkgs.nixlore.dev> <608045.rc5067823725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608045#discussion_r5067925823
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q-/q-text-as-data/package.nix b/pkgs/by-name/q-/q-text-as-data/package.nix
> @@ -27,11 +27,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> -    rm bin/qtextasdata.py
> -
>      # not considered good practice pinning in install_requires
> -    substituteInPlace setup.py --replace-fail 'six==' 'six>='
> +    # rename package name to what we use
> +    substituteInPlace setup.py \
> +      --replace-fail 'six==' 'six>=' \
> +      --replace-fail "name='q'" "name='q-text-as-data'"

This lets us still check other metadata (e.g. the version number)
