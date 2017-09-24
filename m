From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_networking.wireguard:_added_`allowedIpsAsRoutes?= =?utf-8?q?`_boolean_to_control_p=E2=80=A6?=
Date: Sun, 24 Sep 2017 21:51:21 +0000
Message-ID: <29753.rc140668810@nixpkgs.nixlore.dev>
In-Reply-To: <29753.patch.846070e028a6@nixpkgs.nixlore.dev>
References: <29753@nixpkgs.nixlore.dev> <29753.patch.846070e028a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29753#discussion_r140668810
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -148,6 +148,15 @@ let
>          for matching all IPv6 addresses.'';
>        };
>  
> +      allowedIPsAsRoutes = mkOption {

Seems like this would be better as a per-device option instead of a per-peer option, for simplicity. It's hard to imagine a situation in which you'd want this on for some and off for others, and in the event you want it off, that's probably for everyone, so it might be a bit of a pain to have to add the =false entry to each and every peer, especially if you have quite a few of them.
