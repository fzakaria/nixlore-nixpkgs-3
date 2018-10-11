From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redmine: refactor, cleanup, bug fix, and add functionality
Date: Thu, 11 Oct 2018 10:04:04 +0000
Message-ID: <48189.rc224389637@nixpkgs.nixlore.dev>
In-Reply-To: <48189.rc224337732@nixpkgs.nixlore.dev>
References: <48189@nixpkgs.nixlore.dev> <48189.rc224337732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48189#discussion_r224389637
X-GitHub-Login: aanderse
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

Very good point! I'll correct shortly. Thanks!
