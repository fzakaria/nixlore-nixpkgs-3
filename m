From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Tue, 24 Mar 2020 21:14:11 +0000
Message-ID: <83287.rc397465026@nixpkgs.nixlore.dev>
In-Reply-To: <83287.patch.67178ebe23aa@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.patch.67178ebe23aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r397465026
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -0,0 +1,208 @@
> [...]
> +      rtorrent.gid = config.ids.gids.rtorrent;
> +    };
> +
> +    users.extraUsers = mkIf (cfg.user == "rtorrent") {
> +      rtorrent = {
> +        uid = config.ids.uids.rtorrent;
> +        group = cfg.group;
> +        shell = pkgs.bashInteractive;

An actual `shell` is required here?
