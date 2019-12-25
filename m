From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ethminer: 0.18.0-rc.0 -> 0.18.0
Date: Wed, 25 Dec 2019 14:34:58 +0000
Message-ID: <75400.rc361318003@nixpkgs.nixlore.dev>
In-Reply-To: <75400.rc361230427@nixpkgs.nixlore.dev>
References: <75400@nixpkgs.nixlore.dev> <75400.rc361230427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75400#discussion_r361318003
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -92,7 +92,9 @@ in
>  
>        serviceConfig = {
>          DynamicUser = true;
> +        ExecStartPre = "${pkgs.ethminer}/bin/.ethminer-wrapped --list-devices";

this is on purpose, as we have systemd print out the available gpu's, before we start mining.  this is just a sanity check, and to have the list of devices get dumped to systemd log files.
