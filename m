From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/deluge: add user/group/openFirewall opts and extraction packages to path
Date: Tue, 02 Jul 2019 14:59:59 +0000
Message-ID: <64112.rc299529766@nixpkgs.nixlore.dev>
In-Reply-To: <64112.rc299480907@nixpkgs.nixlore.dev>
References: <64112@nixpkgs.nixlore.dev> <64112.rc299480907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64112#discussion_r299529766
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

I lean more towards having an option because I feel that would be more discoverable (via the website, when looking for deluge configuration options). 

I know that it wasn't immediately obvious to me, as a beginner, that I was able to override the `systemd.services.*` attributes set by a module. Also, if I ran into strange behaviour when using a Deluge plugin (due to a missing package that the plugin expected in the PATH), then I'd be more likely to look at options I might have missed first (and then see this option and identify the problem I have) than work out how to override the daemon arguments of Deluge to get more verbose logging, and then look at those logs to work out what is happening, and then work out how to override the path to provide the missing package.

Ultimately, I don't feel that strongly in either direction, so if you'd still prefer I remove that option then I'm happy to do so.
