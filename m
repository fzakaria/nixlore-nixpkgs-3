From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redmine: refactor, cleanup, bug fix, and add functionality
Date: Thu, 11 Oct 2018 07:13:10 +0000
Message-ID: <48189.rc224337732@nixpkgs.nixlore.dev>
In-Reply-To: <48189.patch.975f476cd27c@nixpkgs.nixlore.dev>
References: <48189@nixpkgs.nixlore.dev> <48189.patch.975f476cd27c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48189#discussion_r224337732
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -151,43 +224,80 @@ in
> [...]
> +          mkdir -p ${cfg.stateDir}/public/$i
> +          ln -fs ${cfg.stateDir}/public/$i /run/redmine/public/
> +        done
> +
> +
> +        # start with a fresh config directory
> +        # the config directory is copied instead of linked as some mutable data is stored in there
> +        rm -rf ${cfg.stateDir}/config/*

Now that I am reading a change in the Redmine launch scripts,  I think that `${cfg.stateDir}` should maybe be single-quoted (or fully escaped for shell?)

`rm -rf` as root just sounds a bit too risky with a possibly-space-containing filename…
