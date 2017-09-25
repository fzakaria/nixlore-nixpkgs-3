From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_networking.wireguard:_added_`allowedIpsAsRoutes?= =?utf-8?q?`_boolean_to_control_p=E2=80=A6?=
Date: Mon, 25 Sep 2017 19:23:05 +0000
Message-ID: <29753.rc140873262@nixpkgs.nixlore.dev>
In-Reply-To: <29753.rc140668810@nixpkgs.nixlore.dev>
References: <29753@nixpkgs.nixlore.dev> <29753.rc140668810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29753#discussion_r140873262
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -148,6 +148,15 @@ let
>          for matching all IPv6 addresses.'';
>        };
>  
> +      allowedIPsAsRoutes = mkOption {

I think @zx2c4 is right, it might be more straight forward to only enable/disable that on a per-device level. If you plan to manage some very custom setup you can probably just add some additional services or pre/post exec statements.
I adjusted my PR to do exactly that.
