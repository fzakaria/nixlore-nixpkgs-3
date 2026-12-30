From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: fix endpoint refresh with immutable /etc
Date: Wed, 30 Dec 2026 14:41:16 +0000
Message-ID: <608378.rc5099284403@nixpkgs.nixlore.dev>
In-Reply-To: <608378.patch.53acb9bdb5cb@nixpkgs.nixlore.dev>
References: <608378@nixpkgs.nixlore.dev> <608378.patch.53acb9bdb5cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608378#discussion_r5099284403
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wireguard/dynamic-refresh.nix b/nixos/tests/wireguard/dynamic-refresh.nix
> @@ -72,6 +72,8 @@ in
>            };
>          };
>  
> +        networking.extraHosts = lib.mkOverride 60 "192.168.1.${toString nodes.server.virtualisation.test.nodeNumber} server";

Can you explain the flakiness that you saw, and how this fixes it? Was this flakiness present before your fix?
