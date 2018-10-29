From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Mon, 29 Oct 2018 13:52:35 +0000
Message-ID: <49158.rc228932917@nixpkgs.nixlore.dev>
In-Reply-To: <49158.rc228919364@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev> <49158.rc228919364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#discussion_r228932917
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13208,6 +13208,10 @@ with pkgs;
>  
>    dex-oidc = callPackage ../servers/dex { };
>  
> +  doh-proxy = callPackage ../servers/dns/doh-proxy {
> +    pythonPackages = python3Packages;

It would be bad if we imported `python36Packages` but that's not the case. Python 2/3 is a special case.
