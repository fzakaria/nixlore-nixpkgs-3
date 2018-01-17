From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hll2390dw-cups: init at 4.0.0-1
Date: Wed, 17 Jan 2018 01:06:05 +0000
Message-ID: <33919.rc161932735@nixpkgs.nixlore.dev>
In-Reply-To: <33919.rc161922192@nixpkgs.nixlore.dev>
References: <33919@nixpkgs.nixlore.dev> <33919.rc161922192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33919#discussion_r161932735
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19765,6 +19765,8 @@ with pkgs;
>  
>    canon-cups-ufr2 = callPackage ../misc/cups/drivers/canon { };
>  
> +  hll2390dw-cups = callPackage ../misc/cups/drivers/hll2390dw-cups { };

Well, that's embarassing, I was under the impression that nix-build would've failed, but it seems it either used the system's overlay or the system's packages when building? Unsetting NIX_PATH before nix-building showed very well that it never worked *in that repo*, it worked very well in my overlay though. It is now fixed.
