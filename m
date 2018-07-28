From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfssl: Add new module for cfssl
Date: Sat, 28 Jul 2018 03:05:22 +0000
Message-ID: <44127.rc205930771@nixpkgs.nixlore.dev>
In-Reply-To: <44127.patch.7d7c36f8be6b@nixpkgs.nixlore.dev>
References: <44127@nixpkgs.nixlore.dev> <44127.patch.7d7c36f8be6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44127#discussion_r205930771
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/cfssl.nix b/nixos/modules/services/security/cfssl.nix
> @@ -0,0 +1,205 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.cfssl;
> +in {
> +  options.services.cfssl = {
> +    enable = mkEnableOption ''
> +      Whether to enable the CFSSL CA api-server.

Only use `mkEnableOption "the CFSSL CA api-server"` here, `mkEnableOption` adds the "Whether to enable" thing.
