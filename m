From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q-text-as-data: 2.0.19 -> 3.1.6
Date: Sun, 27 Dec 2026 18:27:17 +0000
Message-ID: <608045.rc5067818174@nixpkgs.nixlore.dev>
In-Reply-To: <608045.patch.04a426b2d5cb@nixpkgs.nixlore.dev>
References: <608045@nixpkgs.nixlore.dev> <608045.patch.04a426b2d5cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608045#discussion_r5067818174
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q-/q-text-as-data/package.nix b/pkgs/by-name/q-/q-text-as-data/package.nix
> @@ -27,11 +27,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> -    # remove broken symlink
> -    rm bin/qtextasdata.py
> -
>      # not considered good practice pinning in install_requires
> -    substituteInPlace setup.py --replace-fail 'six==' 'six>='
> +    # rename package name to what we use
> +    substituteInPlace setup.py \
> +      --replace-fail 'six==' 'six>=' \

Did you consider using [`pythonRelaxDepsHook`](https://nixos.org/manual/nixpkgs/stable/#using-pythonrelaxdepshook)?
