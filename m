From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sun, 25 Nov 2018 00:49:51 +0000
Message-ID: <50951.rc236057485@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.440f19a36fee@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.440f19a36fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236057485
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snug/default.nix b/pkgs/development/python-modules/snug/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  LC_ALL = "en_US.UTF-8";
> +
> +  propagatedBuildInputs =
> +    lib.optionals (isPy27 || isPy33) [ singledispatch ] ++
> +    lib.optionals (isPy27 || isPy33 || isPy34) [ typing ];
> +
> +  checkInputs = [ pytest pytest-mock gentools ];
> +  checkPhase ="pytest";

```suggestion
  checkPhase = "pytest";
```
