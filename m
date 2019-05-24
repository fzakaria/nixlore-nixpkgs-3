From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Fri, 24 May 2019 15:36:03 +0000
Message-ID: <58552.rc287413421@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287413421
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -20,45 +44,143 @@ in {
> [...]
> -      serviceConfig.ExecStart = "${pkgs.deluge}/bin/deluge --ui web";
> -      serviceConfig.User = "deluge";
> -      serviceConfig.Group = "deluge";
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${pkgs.deluge}/bin/deluge-web \
> +            --config ${configDir} \
> +            ${optionalString (cfg.web.port != null) "--port ${toString cfg.web.port}"}

And then you can get rid of this `optionalString` here, because `port` can never be null anyways (and it couldn't before either, because you didn't use `nullOr` in the type).
