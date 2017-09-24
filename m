From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_networking.wireguard:_added_`allowedIpsAsRoutes?= =?utf-8?q?`_boolean_to_control_p=E2=80=A6?=
Date: Sun, 24 Sep 2017 23:21:23 +0000
Message-ID: <29753.rc140670750@nixpkgs.nixlore.dev>
In-Reply-To: <29753.rc140668810@nixpkgs.nixlore.dev>
References: <29753@nixpkgs.nixlore.dev> <29753.rc140668810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29753#discussion_r140670750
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

You can't give an allowed ips of 0.0.0.0/0 to multiple peers on a single interface, so I'm not totally certain what you mean.
