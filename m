From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] NixOS: use overlays when nixpkgs.pkgs is set
Date: Sat, 27 Oct 2018 23:42:59 +0000
Message-ID: <49256.rc228729870@nixpkgs.nixlore.dev>
In-Reply-To: <49256.patch.b60dccbf4f02@nixpkgs.nixlore.dev>
References: <49256@nixpkgs.nixlore.dev> <49256.patch.b60dccbf4f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49256#discussion_r228729870
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -54,6 +55,12 @@ let
>      check = builtins.isAttrs;
>    };
>  
> +  defaultPkgs = import ../../.. {

As a side note and while at it: Maybe it would make sense to import `../../../pkgs/top-level` instead, so it won't go via `impure.nix`.
