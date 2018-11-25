From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sun, 25 Nov 2018 08:59:14 +0000
Message-ID: <50951.rc236065349@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.7fbc7acb2b26@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.7fbc7acb2b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236065349
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gentools/default.nix b/pkgs/development/python-modules/gentools/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "ariebovenberg";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1sm6cqi7fv2k3pc68r7wvvjjz8y6cjmz8bvxgqfa4v4wxibwnwrl";
> +  };
> +
> +  propagatedBuildInputs =
> +    lib.optionals (isPy27 || isPy33 || isPy34 ) [ typing ] ++

Please do the same as what has been done in `snug` with `pythonOlder`.
