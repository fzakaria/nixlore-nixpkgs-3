From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove networking.hostConf option
Date: Mon, 25 Nov 2019 00:28:35 +0000
Message-ID: <74032.rc349959851@nixpkgs.nixlore.dev>
In-Reply-To: <74032.rc349921832@nixpkgs.nixlore.dev>
References: <74032@nixpkgs.nixlore.dev> <74032.rc349921832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74032#discussion_r349959851
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -41,19 +41,6 @@ in
>        '';
>      };
>  
> -    networking.hostConf = lib.mkOption {
> -      type = types.lines;
> -      default = "multi on";

This should happen inside the `file` part of `nsswitch.conf`, so before and regardless of which resolver is used to do DNS lookups.

For context, this was introduced during https://github.com/nixos/nixpkgs/issues/19148, and seems to be the default on ArchLinux.
