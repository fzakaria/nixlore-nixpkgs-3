From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: use latest qt
Date: Wed, 27 Nov 2019 10:17:54 +0000
Message-ID: <74289.rc351202397@nixpkgs.nixlore.dev>
In-Reply-To: <74289.rc350971774@nixpkgs.nixlore.dev>
References: <74289@nixpkgs.nixlore.dev> <74289.rc350971774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74289#discussion_r351202397
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21608,7 +21608,7 @@ in
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
>    };
>  
> -  zoom-us = libsForQt59.callPackage ../applications/networking/instant-messengers/zoom-us { };
> +  zoom-us = libsForQt5.callPackage ../applications/networking/instant-messengers/zoom-us { };

Qt has an ABI stability guarantee. It's always forward compatible.
