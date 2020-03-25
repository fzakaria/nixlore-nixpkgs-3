From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Wed, 25 Mar 2020 14:24:51 +0000
Message-ID: <83287.rc397894576@nixpkgs.nixlore.dev>
In-Reply-To: <83287.rc397465458@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.rc397465458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r397894576
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -0,0 +1,208 @@
> [...]
> +
> +    users.extraUsers = mkIf (cfg.user == "rtorrent") {
> +      rtorrent = {
> +        uid = config.ids.uids.rtorrent;
> +        group = cfg.group;
> +        shell = pkgs.bashInteractive;
> +        home = cfg.dataDir;
> +        createHome = true;

I don't really see the difference, since the rtorrent user needs a `shell` and `home` why use `tmpfiles` instead of `createHome` ?
