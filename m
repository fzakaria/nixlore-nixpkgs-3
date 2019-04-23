From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbget: fix broken service, as well as some improvements
Date: Tue, 23 Apr 2019 08:11:46 +0000
Message-ID: <60019.rc277561041@nixpkgs.nixlore.dev>
In-Reply-To: <60019.rc277523519@nixpkgs.nixlore.dev>
References: <60019@nixpkgs.nixlore.dev> <60019.rc277523519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60019#discussion_r277561041
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -4,32 +4,34 @@ with lib;
> [...]
>    cfg = config.services.nzbget;
> -  dataDir = builtins.dirOf cfg.configFile;
> -in {
> -  options = {
> -    services.nzbget = {
> -      enable = mkEnableOption "NZBGet";
> +  pkg = pkgs.nzbget;
> +  stateDir = "/var/lib/nzbget";

Hmm, ok. I wasn't familiar with how `StateDirectory` worked that you just give it the name of the directory that it should be named within `/var/lib/`.

If it wasn't for that it would have been more flexible. That makes sense but is still annoying :-)
