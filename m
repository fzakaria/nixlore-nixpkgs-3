From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redmine: fix permissions & cleanup
Date: Sat, 02 Mar 2019 17:15:26 +0000
Message-ID: <56243.rc261834257@nixpkgs.nixlore.dev>
In-Reply-To: <56243.rc261830802@nixpkgs.nixlore.dev>
References: <56243@nixpkgs.nixlore.dev> <56243.rc261830802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56243#discussion_r261834257
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -252,28 +266,28 @@ in
> [...]
> -        done
> -
> -        for i in plugin_assets themes; do
> -          mkdir -p "${cfg.stateDir}/public/$i"
> -          ln -fs "${cfg.stateDir}/public/$i" /run/redmine/public/
> -        done
> -
> +        mkdir -m 0750 -p \

I do prefer declaring expected directory structure in systemd notation instead of shell scripts setting it up (so [`StateDirectory=, CacheDirectory=, LogsDirectory=, and ConfigurationDirectory= ` over] `tmpfiles.d` over `bash)` - but that's more personal preference than general consensus.

Looking deeper into the setup script, do we really need to set all this up at each start, or can't we pre-build parts of the structure through nix?
