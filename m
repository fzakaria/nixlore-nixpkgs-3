From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Mon, 09 Sep 2019 13:00:34 +0000
Message-ID: <68327.rc322228351@nixpkgs.nixlore.dev>
In-Reply-To: <68327.rc322073949@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.rc322073949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r322228351
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,273 @@
> +{ config, lib, pkgs, ... }:
> +with lib;
> +
> +let
> +  cfg = config.services.moin;
> +  pkg = pkgs.python27Packages.moinmoin;
> +  dataDir = "/var/lib/moin";

From the feedback on my previous module PR I figured it's preferred to have `dataDir` hardcoded under `/var/lib`. You can also bind-mount the external storage as `/var/lib/moin`, this way you should be able to configure systemd to wait for the mount before starting the wiki.

@aanderse I'm a fan of the systemd sandboxing options that `StateDirectory` enables, however this module doesn't have it's own unit file as everything is run under uWSGI daemon. Maybe using e.g. `spawn-fcgi` instead of uWSGI would be better in this regard, the wiki supports FastCGI as well, not sure about performance though.
