From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow multiple ech configurations
Date: Sun, 27 Dec 2026 19:48:52 +0000
Message-ID: <593758.rc5068159291@nixpkgs.nixlore.dev>
In-Reply-To: <593758.patch.0a3fef2d3138@nixpkgs.nixlore.dev>
References: <593758@nixpkgs.nixlore.dev> <593758.patch.0a3fef2d3138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593758#discussion_r5068159291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -649,41 +651,55 @@ in
> [...]
> +      echConfigurations = mkOption {
> +        default = [ ];
> +        type = types.listOf (
> +          types.submodule {
> +            options = {
> +              configFile = mkOption {
> +                type = types.pathWith { inStore = false; };
> +                example = "/var/lib/nginx/ech-2026.pem";

Isn't the default now missing here?

> The option `services.nginx.echConfigurations."[definition 1-entry 1]".configFile' was accessed but has no value defined. Try setting the option.
