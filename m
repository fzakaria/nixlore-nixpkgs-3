From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_2_2: init at 2.2
Date: Wed, 10 Apr 2019 13:56:45 +0000
Message-ID: <59212.rc273973255@nixpkgs.nixlore.dev>
In-Reply-To: <59212.patch.d2de73f42cec@nixpkgs.nixlore.dev>
References: <59212@nixpkgs.nixlore.dev> <59212.patch.d2de73f42cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59212#discussion_r273973255
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2357,6 +2357,10 @@ in {
>      gdal = self.gdal;
>    };
>  
> +  django_2_2 = callPackage ../development/python-modules/django/2_2.nix {
> +    gdal = self.gdal;

Should not be necessary unless we explicitly want `pkgs.gdal`.
