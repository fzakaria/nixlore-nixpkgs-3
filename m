From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/pillow: Disable tests on Darwin
Date: Tue, 20 Dec 2016 00:23:36 +0000
Message-ID: <21293.rc93149468@nixpkgs.nixlore.dev>
In-Reply-To: <21293.patch.6bce0dc23f2b@nixpkgs.nixlore.dev>
References: <21293@nixpkgs.nixlore.dev> <21293.patch.6bce0dc23f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21293#discussion_r93149468
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18871,7 +18871,7 @@ in {
>        sha256 = "0ee9975c05602e755ff5000232e0335ba30d507f6261922a658ee11b1cec36d1";
>      };
>  
> -    doCheck = !isPyPy;
> +    doCheck = if stdenv.isDarwin then false else !isPyPy;

`stdenv.isDarwin && !isPyPy`
