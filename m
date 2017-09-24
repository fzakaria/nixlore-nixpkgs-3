From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_networking.wireguard:_added_`allowedIpsAsRoutes?= =?utf-8?q?`_boolean_to_control_p=E2=80=A6?=
Date: Sun, 24 Sep 2017 22:15:57 +0000
Message-ID: <29753.rc140669320@nixpkgs.nixlore.dev>
In-Reply-To: <29753.rc140668810@nixpkgs.nixlore.dev>
References: <29753@nixpkgs.nixlore.dev> <29753.rc140668810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29753#discussion_r140669320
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

Your comment makes sens. In my scenario I have a bunch of machines which are allowed to originate `::/0` and some that only have a /28 assigned to them. So I would prefer a per peer configuration. Peers with `::/0` are announcing routes to my machine, the ones with static networks wont. So the per-peer option makes sense for me.

I am not in favor of a "global" (per-device) option which could be flipped per-peer. That seems like a bit too much complexity for this kind of thing.

What do you think?
