From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/deluge: add user/group/openFirewall opts and extraction packages to path
Date: Tue, 02 Jul 2019 14:34:07 +0000
Message-ID: <64112.rc299515158@nixpkgs.nixlore.dev>
In-Reply-To: <64112.rc299480907@nixpkgs.nixlore.dev>
References: <64112@nixpkgs.nixlore.dev> <64112.rc299480907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64112#discussion_r299515158
X-GitHub-Login: infinisil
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

I don't think we need an option for that. A default set of these packages without `unrar` seems fine. And if people do need `unrar` they can add it with `systemd.services.deluge.path = [ pkgs.unrar ]` themselves. Does that sound alright to you?
