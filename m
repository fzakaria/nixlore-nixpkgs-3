From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vnstat: add option to start vnstatd
Date: Sun, 23 Oct 2016 17:55:36 +0000
Message-ID: <19809.rc84600565@nixpkgs.nixlore.dev>
In-Reply-To: <19809.patch.0f8489e4b841@nixpkgs.nixlore.dev>
References: <19809@nixpkgs.nixlore.dev> <19809.patch.0f8489e4b841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19809#discussion_r84600565
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vnstat.nix b/nixos/modules/services/monitoring/vnstat.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.services.vnstat;
> +in {
> +  options.services.vnstat = {
> +    enable = mkEnableOption "If enabled, vnstatd will be started to update the network usage statistics.";

This will render poorly. `mkEnableOption` already adds some boilerplate text to the description. Also, I think the consensus is to phase out usage of `mkEnableOption`.
