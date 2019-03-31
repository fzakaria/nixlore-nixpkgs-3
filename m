From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Sun, 31 Mar 2019 23:46:22 +0000
Message-ID: <58552.rc270691517@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r270691517
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -20,9 +60,93 @@ in {
> [...]
> +          example = {
> +            download_location = "/srv/torrents/";
> +            max_upload_speed = "1000.0";
> +            share_ratio_limit = "2.0";
> +            allow_remote = true;
> +          };
> +          description = ''
> +            Deluge core configuration for the core.conf file. Only has

Do you know of a reference we could link to for the available options? You can add `daemon_port` and `listen_ports` to the example to make users aware of these options.
