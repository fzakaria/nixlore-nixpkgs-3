From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbget: fix broken service, as well as some improvements
Date: Tue, 23 Apr 2019 05:37:19 +0000
Message-ID: <60019.rc277523519@nixpkgs.nixlore.dev>
In-Reply-To: <60019.patch.5b76046db381@nixpkgs.nixlore.dev>
References: <60019@nixpkgs.nixlore.dev> <60019.patch.5b76046db381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60019#discussion_r277523519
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

I'm not a big fan of hardcoding this path, I would prefer if we still had the dataDir option. Much because I tend to move things if I set things up... :-)
