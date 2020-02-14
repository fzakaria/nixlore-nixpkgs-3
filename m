From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.bump2version: init at 1.0.0
Date: Fri, 14 Feb 2020 02:57:30 +0000
Message-ID: <80053.rc379229328@nixpkgs.nixlore.dev>
In-Reply-To: <80053.r358686779@nixpkgs.nixlore.dev>
References: <80053@nixpkgs.nixlore.dev> <80053.r358686779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80053#discussion_r379229328
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bump2version/default.nix b/pkgs/development/python-modules/bump2version/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  disabled = isPy27;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "110r2gkir8hcpn1z8qmd833rnbblplszzn24i7nhbr052ciklkyd";
> +  };
> +
> +  doCheck = false;

if tests aren't included in the pypi sdist, then please checkout from github.

Unit tests are really import to ensure the package isn't broken when we do updates.
