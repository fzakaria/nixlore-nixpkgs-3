From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_networking.wireguard:_added_`allowedIpsAsRoutes?= =?utf-8?q?`_boolean_to_control_p=E2=80=A6?=
Date: Mon, 25 Sep 2017 08:39:50 +0000
Message-ID: <29753.rc140717014@nixpkgs.nixlore.dev>
In-Reply-To: <29753.rc140668810@nixpkgs.nixlore.dev>
References: <29753@nixpkgs.nixlore.dev> <29753.rc140668810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29753#discussion_r140717014
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -148,6 +148,15 @@ let
>          for matching all IPv6 addresses.'';
>        };
>  
> +      allowedIPsAsRoutes = mkOption {

I think he talks about routing policies, where some peers are allowed to announce all subnet sizes in `::/0` using a dynamic routing protocol and some peers only have static/precalculated routes that can be set by the module itself.
