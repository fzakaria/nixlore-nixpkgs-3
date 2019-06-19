From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-filter: init at 2.1.0
Date: Wed, 19 Jun 2019 20:14:20 +0000
Message-ID: <63504.rc295503889@nixpkgs.nixlore.dev>
In-Reply-To: <63504.patch.1cad1ecddb37@nixpkgs.nixlore.dev>
References: <63504@nixpkgs.nixlore.dev> <63504.patch.1cad1ecddb37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63504#discussion_r295503889
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "2.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3dafb7d2810790498895c22a1f31b2375795910680ac9c1432821cbedb1e176d";
> +  };
> +
> +  doCheck = false;

It's best to leave a reason for disabling tests. In this case the tests seem to require `crispy_forms` which isn't in nixpkgs (yet).
