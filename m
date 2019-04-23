From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbget: fix broken service, as well as some improvements
Date: Tue, 23 Apr 2019 08:03:17 +0000
Message-ID: <60019.rc277558120@nixpkgs.nixlore.dev>
In-Reply-To: <60019.rc277523519@nixpkgs.nixlore.dev>
References: <60019@nixpkgs.nixlore.dev> <60019.rc277523519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60019#discussion_r277558120
X-GitHub-Login: flokli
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

Having ways to specify a custom `dataDir` complicates a lot of things, wrt. setting up these directories - we need to use `systemd.tmpfiles.rules` to set up these directories, instead of just `StateDirectory` - dynamic users are also problematic (see thread around https://github.com/NixOS/nixpkgs/pull/56265#discussion_r267738399).

If you want to have e.g. some files at a separate location, can't you just configure nzbget itself (or mount it inside `/var/lib/nzbget/…`)?
