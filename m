From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload: init at stable
Date: Wed, 26 Oct 2016 10:36:12 +0000
Message-ID: <19833.rc85094406@nixpkgs.nixlore.dev>
In-Reply-To: <19833.patch.a22c990e3300@nixpkgs.nixlore.dev>
References: <19833@nixpkgs.nixlore.dev> <19833.patch.a22c990e3300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19833#discussion_r85094406
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pyload/default.nix b/pkgs/applications/networking/pyload/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pyload";
> +    repo = "pyload";
> +    rev = "stable";
> +    sha256 = "13as5z38v4iaq9fziiq5cim3bmllwcf4dhpigh7mvrih93pn90hn";
> +  };
> +
> +  installPhase =

looking a bit further at the package, it seems it is a Python package that uses `paver`. We have `paver` in `python-packages.nix`. And it's possible to create a `setup.py` with `paver generate_setup`. Doing that should result in a `setup.py` allowing the package to be installed with `buildPythonApplication`.
