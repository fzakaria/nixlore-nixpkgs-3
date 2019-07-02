From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/deluge: add user/group/openFirewall opts and extraction packages to path
Date: Tue, 02 Jul 2019 13:56:55 +0000
Message-ID: <64112.rc299496643@nixpkgs.nixlore.dev>
In-Reply-To: <64112.rc299480907@nixpkgs.nixlore.dev>
References: <64112@nixpkgs.nixlore.dev> <64112.rc299480907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64112#discussion_r299496643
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

I've moved this list to an option, keeping the current packages (w/out `unrar`) as the default, so that users can add unfree packages if they want.
