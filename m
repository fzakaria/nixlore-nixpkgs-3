From: "csingley" <csingley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/rtorrent: add rtorrent tmux service (user and system)
Date: Fri, 27 Oct 2017 12:32:41 +0000
Message-ID: <30850.rc147398454@nixpkgs.nixlore.dev>
In-Reply-To: <30850.rc147333167@nixpkgs.nixlore.dev>
References: <30850@nixpkgs.nixlore.dev> <30850.rc147333167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30850#discussion_r147398454
X-GitHub-Login: csingley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -0,0 +1,161 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "forking";
> +        KillMode = "none";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStart = "${pkgs.tmux}/bin/tmux new-session -c ${cfg.dataDir} -s rtorrent -n rtorrent -d rtorrent -n -o import=${cfg.configFile}";
> +        ExecStop = "${pkgs.bash}/bin/bash -c \"tmux send-keys -t rtorrent C-q && while pidof rtorrent > /dev/null; do sleep 0.5; done\"";

Yeah it's a little reminiscent of creaky init scripts.
On the plus side, it's at least a fairly well tested hack; lots of people have been using it on Arch for a few years:

https://wiki.archlinux.org/index.php/RTorrent#Systemd_services_using_tmux_or_screen
