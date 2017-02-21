From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Tue, 21 Feb 2017 14:36:48 +0000
Message-ID: <17106.rc102220670@nixpkgs.nixlore.dev>
In-Reply-To: <17106.rc102099621@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev> <17106.rc102099621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r102220670
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs-server.nix b/nixos/modules/services/network-filesystems/openafs-server.nix
> @@ -0,0 +1,146 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ openafsPkgs ];
> +
> +    system.activationScripts.openafsServer = stringAfter
> +    [ (if config.services.openafsClient.enable then "openafs" else "etc") ] ''

It could be done in `preStart`. I wasn't able yet to figure out, what to do in `activationScripts` and when to use `preStart` of a service. Is `preStart` preferred for services?
