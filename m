From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: reinit at 1.0.8
Date: Fri, 17 Mar 2017 14:43:30 +0000
Message-ID: <23985.rc106664977@nixpkgs.nixlore.dev>
In-Reply-To: <23985.rc106657386@nixpkgs.nixlore.dev>
References: <23985@nixpkgs.nixlore.dev> <23985.rc106657386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23985#discussion_r106664977
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
> @@ -34,4 +34,9 @@ rec {
>  
>    stellar-core = callPackage ./stellar-core.nix { };
>  
> +  zcash = callPackage ./zcash {
> +    withGui = false;
> +    openssl = pkgs.openssl_1_1_0;
> +    boost = pkgs.boost163;

Right, I changed these 2 lines without documenting them. One sec, fixing this to pass it from the param.
