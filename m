From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fail2ban: Add `actions` and `filters` options
Date: Tue, 08 Dec 2026 19:55:31 +0000
Message-ID: <565770.rc4846825702@nixpkgs.nixlore.dev>
In-Reply-To: <565770.patch.4e17ba6a00f7@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev> <565770.patch.4e17ba6a00f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770#discussion_r4846825702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208195531.fLlnv64btvTAgf1eiFqmc1kZ3opoLcz3oxYR5OrluRg@z>

> diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
> @@ -1,7 +1,11 @@
> -{ pkgs, ... }:
> +{ pkgs, lib, ... }:
>  {
>    name = "fail2ban";
>  
> +  meta.maintainers = with lib.maintainers; [

Please inherit from the package
