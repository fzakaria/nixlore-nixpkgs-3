From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zcash: init at 1.0.0
Date: Sat, 29 Oct 2016 15:12:15 +0000
Message-ID: <19944.rc85642251@nixpkgs.nixlore.dev>
In-Reply-To: <19944.rc85518256@nixpkgs.nixlore.dev>
References: <19944@nixpkgs.nixlore.dev> <19944.rc85518256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19944#discussion_r85642251
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12068,8 +12070,17 @@ in
>  
>    altcoins = recurseIntoAttrs ( callPackage ../applications/altcoins {
>      callPackage = newScope { boost = boost155; };
> -  } );
> +  } ) // (
> +    let callPackage = newScope { boost = boost162; openssl = openssl_1_1_0; };

I think we should move this into zcash.nix - pass `boots` and `openssl` from the top and create a scoped `callPackage` inside.
