From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/deluge: add user/group/openFirewall opts and extraction packages to path
Date: Tue, 02 Jul 2019 15:22:36 +0000
Message-ID: <64112.rc299541880@nixpkgs.nixlore.dev>
In-Reply-To: <64112.rc299480907@nixpkgs.nixlore.dev>
References: <64112@nixpkgs.nixlore.dev> <64112.rc299480907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64112#discussion_r299541880
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -118,36 +118,78 @@ in {
> [...]
>  
>      systemd.services.deluged = {
>        after = [ "network.target" ];
>        description = "Deluge BitTorrent Daemon";
>        wantedBy = [ "multi-user.target" ];
> -      path = [ pkgs.deluge ];
> +      # Extraction utilities are required for the built-in "Extractor" plugin.
> +      path = with pkgs; [ deluge unrar unzip gnutar xz p7zip bzip2 ];

I considered that when changing this to an option, but there are other built-in plugins included with Deluge (and users can load their own plugins), which may require other packages be available. I've only used the "Extractor" plugin myself, so I don't know what other plugins might expect. Providing users an easy way to add packages to Deluge's path would be useful to support these use-cases.
