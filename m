From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ping: init 0.6.0
Date: Wed, 27 Feb 2019 03:43:24 +0000
Message-ID: <56428.rc260582902@nixpkgs.nixlore.dev>
In-Reply-To: <56428.rc260582277@nixpkgs.nixlore.dev>
References: <56428@nixpkgs.nixlore.dev> <56428.rc260582277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56428#discussion_r260582902
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9016,6 +9016,8 @@ in
>  
>    phantomjs2 = libsForQt5.callPackage ../development/tools/phantomjs2 { };
>  
> +  ping = callPackages ../development/web/ping { };

Also I don't think this belongs in `development/web`.

This is a gui application that is useful for debugging web API's, so maybe `applications/networking`.

##### Note that our organization in nixpkgs is kinda questionable at times
