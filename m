From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Tue, 21 Feb 2017 15:15:54 +0000
Message-ID: <17106.rc102230657@nixpkgs.nixlore.dev>
In-Reply-To: <17106.rc102099706@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev> <17106.rc102099706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r102230657
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs-server.nix b/nixos/modules/services/network-filesystems/openafs-server.nix
> @@ -0,0 +1,146 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ openafsPkgs ];
> +
> +    system.activationScripts.openafsServer = stringAfter
> +    [ (if config.services.openafsClient.enable then "openafs" else "etc") ] ''
> +      mkdir -p /etc/openafs/server
> +      cp -r ${afsConfig}/* /etc/openafs

I could refer to the copy inside `/etc/openafs` in `preStart`, but I could not leave out the copying to `/etc/openafs`. The other client-side tools, like `aklog` etc., need access to the config files in the compile time-specified location, which is `/etc/openafs`.

It all boils down to the following two phenomena:
1. Both, the client and the server need access to a single compile time-specified location, where they reference disjunct sets of config files.
2. The server needs writing access to its own configuration.

This situation cannot (to my knowledge) be solved with `environment.etc` linking, as no two sources can link into the same location in `/etc/static`. And I need write access which can also only be solved by copying files around.
