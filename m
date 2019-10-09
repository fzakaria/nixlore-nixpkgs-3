From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Wed, 09 Oct 2019 09:47:39 +0000
Message-ID: <70754.rc332923068@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.d6c2235cf4df@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.d6c2235cf4df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r332923068
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13600,6 +13600,12 @@ in
>  
>    shhopt = callPackage ../development/libraries/shhopt { };
>  
> +  signond = libsForQt5.callPackage ../development/libraries/signond { };

If these derivations provide libraries, then they need to go into `mkLibsForQt5` instead of the top level.
