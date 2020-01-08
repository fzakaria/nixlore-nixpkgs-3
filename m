From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: init
Date: Wed, 08 Jan 2020 03:13:14 +0000
Message-ID: <77252.rc364048381@nixpkgs.nixlore.dev>
In-Reply-To: <77252.patch.1393e8bf9ea5@nixpkgs.nixlore.dev>
References: <77252@nixpkgs.nixlore.dev> <77252.patch.1393e8bf9ea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77252#discussion_r364048381
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.corerad = {
> +      description = "CoreRAD IPv6 NDP RA daemon";
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        PermissionsStartOnly = true;

This line isn't needed, and in fact deprecated.
