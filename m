From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdns-recursor: implement a `settings` option
Date: Mon, 26 Aug 2019 13:49:44 +0000
Message-ID: <67251.rc317612014@nixpkgs.nixlore.dev>
In-Reply-To: <67251.patch.0e0a533d9a18@nixpkgs.nixlore.dev>
References: <67251@nixpkgs.nixlore.dev> <67251.patch.0e0a533d9a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67251#discussion_r317612014
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
> @@ -117,17 +119,53 @@ in {
>        '';
>      };
>  
> -    extraConfig = mkOption {

You should add a `mkRemovedOptionModule` for this
