From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkdocs-exclude: Init at 1.0.1
Date: Wed, 13 Feb 2019 11:17:05 +0000
Message-ID: <55487.rc256350998@nixpkgs.nixlore.dev>
In-Reply-To: <55487.patch.af48af4e201e@nixpkgs.nixlore.dev>
References: <55487@nixpkgs.nixlore.dev> <55487.patch.af48af4e201e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55487#discussion_r256350998
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-exclude/default.nix b/pkgs/development/python-modules/mkdocs-exclude/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  pname = "mkdocs-exclude";
> +  version = "1.0.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "12bjkgmhrd2c7hjszrvw6yp0p4b8y7sb3cadg23p0g60p598xpxp";
> +  };
> +  buildInputs = [ setuptools mkdocs ];

`mkdocs` is a `propagatedBuildInputs` and `setuptools` a `nativeBuildInputs`.
