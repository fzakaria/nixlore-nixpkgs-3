From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Mon, 29 Oct 2018 12:52:19 +0000
Message-ID: <49158.rc228911294@nixpkgs.nixlore.dev>
In-Reply-To: <49158.patch.39edfe5a2dbf@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev> <49158.patch.39edfe5a2dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#discussion_r228911294
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13208,6 +13208,8 @@ with pkgs;
>  
>    dex-oidc = callPackage ../servers/dex { };
>  
> +  doh-proxy = python3Packages.callPackage ../servers/dns/doh-proxy { };

Please use only `callPackage` and instead pass `python3` as an argument. This allows users to override the python packages specifically for this application.
