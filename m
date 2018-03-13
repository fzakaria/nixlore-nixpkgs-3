From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altcoins.bitcoin-unlimited: 1.0.2.0 - > 1.0.3.0
Date: Tue, 13 Mar 2018 13:57:17 +0000
Message-ID: <36715.rc174139337@nixpkgs.nixlore.dev>
In-Reply-To: <36715.patch.9bba87a2587a@nixpkgs.nixlore.dev>
References: <36715@nixpkgs.nixlore.dev> <36715.patch.9bba87a2587a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36715#discussion_r174139337
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
> @@ -10,8 +10,8 @@ rec {
>    bitcoin-abc  = libsForQt5.callPackage ./bitcoin-abc.nix { boost = boost165; withGui = true; };
>    bitcoind-abc = callPackage ./bitcoin-abc.nix { boost = boost165; withGui = false; };
>  
> -  bitcoin-unlimited  = callPackage ./bitcoin-unlimited.nix { withGui = true; };
> -  bitcoind-unlimited = callPackage ./bitcoin-unlimited.nix { withGui = false; };
> +  bitcoin-unlimited  = callPackage ./bitcoin-unlimited.nix { boost = boost165; withGui = true; };
> +  bitcoind-unlimited = callPackage ./bitcoin-unlimited.nix { boost = boost165; withGui = false; };

With the patch from  #36835, overriding boost is not needed anymore.
