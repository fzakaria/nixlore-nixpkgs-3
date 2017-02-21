From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Tue, 21 Feb 2017 15:06:08 +0000
Message-ID: <17106.rc102228194@nixpkgs.nixlore.dev>
In-Reply-To: <17106.rc102099706@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev> <17106.rc102099706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r102228194
X-GitHub-Login: joachifm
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

I'm referring to https://github.com/spacefrogg/nixpkgs/blob/58fd7339bdacc728e9ce619fbd6ce70478f72ed3/nixos/modules/services/network-filesystems/openafs-client.nix#L83
