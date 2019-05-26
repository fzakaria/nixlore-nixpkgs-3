From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Sun, 26 May 2019 14:30:21 +0000
Message-ID: <58552.rc287600510@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287600510
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -15,50 +39,160 @@ in {
> [...]
>    config = mkIf cfg.enable {
> 
> +    systemd.tmpfiles.rules = [ "d '${configDir}' 0770 deluge deluge" ]
> +    ++ optional (hasAttr "download_location" cfg.config)
> +      "d '${cfg.config.download_location}' 0770 deluge deluge"
> +    ++ optional (hasAttr "torrentfiles_location" cfg.config)
> +      "d '${cfg.config.torrentfiles_location}' 0770 deluge deluge"
> +    ++ optional (hasAttr "move_completed_path" cfg.config)

And something minor here too: `hasAttr "name" value` is equivalent to `value ? name`, so you can use `optional (cfg.config ? move_completed_path)` and such here.
