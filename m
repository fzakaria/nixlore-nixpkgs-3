From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rayfish: init
Date: Fri, 18 Dec 2026 22:03:18 +0000
Message-ID: <601808.rc4983832280@nixpkgs.nixlore.dev>
In-Reply-To: <601808.rc4983183233@nixpkgs.nixlore.dev>
References: <601808@nixpkgs.nixlore.dev> <601808.rc4983183233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808#discussion_r4983832280
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rayfish.nix b/nixos/tests/rayfish.nix
> @@ -0,0 +1,27 @@
> +{ lib, ... }:
> +{
> +  name = "rayfish";
> +  meta.maintainers = with lib.maintainers; [ malix ];
> +
> +  nodes.machine = {

Kept nodes here since multi-container VLAN tests rely on vde_plug2tap / `/dev/net/tun` which are currently disabled on Hydra
