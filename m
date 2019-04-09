From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Tue, 09 Apr 2019 16:59:46 +0000
Message-ID: <59211.rc273595168@nixpkgs.nixlore.dev>
In-Reply-To: <59211.r224535837@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.r224535837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r273595168
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.mautrix-whatsapp = {
> +      description = "Mautrix-WhatsApp Service - A WhatsApp bridge for Matrix";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {

Please make this a service with `DynamicUser`, with `mautrix-whatsapp` as `StateDirectory`.
