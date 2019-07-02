From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/deluge: add user/group/openFirewall opts and extraction packages to path
Date: Tue, 02 Jul 2019 13:56:56 +0000
Message-ID: <64112.rc299496650@nixpkgs.nixlore.dev>
In-Reply-To: <64112.rc299479935@nixpkgs.nixlore.dev>
References: <64112@nixpkgs.nixlore.dev> <64112.rc299479935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64112#discussion_r299496650
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -118,36 +118,78 @@ in {
> [...]
> +          '';
> +        };
>        };
>  
>        deluge.web = {
>          enable = mkEnableOption "Deluge Web daemon";
> +
> +        user = mkOption {

Personally, I don't have a need for both daemons to run as different users, but I figured it was easy enough to do and it might be useful for someone. 

Once example that I can think of: I've got a bunch of iptables rules to mark packets from the deluge user, I might want to run the web interface as a different user to the `deluged` daemon so that the web interfaces' packets are not marked.
