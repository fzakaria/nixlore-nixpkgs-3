From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_2_2: init at 2.2
Date: Wed, 10 Apr 2019 13:55:45 +0000
Message-ID: <59212.rc273972697@nixpkgs.nixlore.dev>
In-Reply-To: <59212.patch.d2de73f42cec@nixpkgs.nixlore.dev>
References: <59212@nixpkgs.nixlore.dev> <59212.patch.d2de73f42cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59212#discussion_r273972697
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django/2_2.nix b/pkgs/development/python-modules/django/2_2.nix
> @@ -0,0 +1,43 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "06d1x1a4vqzwmv73sixpcf993fj2rxzrl61617hi8387zgj46dbw";
> +  };
> +
> +  patches = stdenv.lib.optionals withGdal [

```suggestion
  patches = stdenv.lib.optional withGdal
```
