From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns: init at 4.0.1
Date: Sun, 18 Sep 2016 11:13:10 +0000
Message-ID: <18718.rc79303488@nixpkgs.nixlore.dev>
In-Reply-To: <18718.patch.b0a1c0b343a0@nixpkgs.nixlore.dev>
References: <18718@nixpkgs.nixlore.dev> <18718.patch.b0a1c0b343a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18718#discussion_r79303488
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/powerdns.nix b/nixos/modules/services/networking/powerdns.nix
> @@ -0,0 +1,65 @@
> [...]
> +let
> +  cfg = config.services.powerdns;
> +  configDir = pkgs.writeTextDir "pdns.conf" "${cfg.extraConfig}";
> +in {
> +  options = {
> +    services.powerdns = {
> +      enable = mkOption {
> +        default = false;

Missing `type = types.bool` or use `mkEnableOption`
