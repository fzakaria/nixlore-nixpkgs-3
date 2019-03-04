From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Mon, 04 Mar 2019 21:24:07 +0000
Message-ID: <56423.rc262248850@nixpkgs.nixlore.dev>
In-Reply-To: <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r262248850
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +in {
> +  options = {
> +    services.unit = {
> +      enable = mkEnableOption "Unit App Server";
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.unit;
> +        description = "Unit package to use.";

Do you need this option? Because if you don't, I prefer to not have such an option. There are mixed opinions on this though, see https://github.com/NixOS/nixpkgs/issues/50476.
