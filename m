From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Wed, 25 Mar 2020 14:22:44 +0000
Message-ID: <83287.rc397892850@nixpkgs.nixlore.dev>
In-Reply-To: <83287.rc397465026@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.rc397465026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r397892850
X-GitHub-Login: iv-nn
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

Yes, rtorrent config use `execute.nothrow` to start shell commands. In the default config provided it's used to create the required directories in the `dataDir`, to write the process pid to a file and to change the rpc socket owner and permissions. While I should, and probably will, rewrite this module so these actions are done by systemd there will still be a need for a shell by users with a more complex config.
