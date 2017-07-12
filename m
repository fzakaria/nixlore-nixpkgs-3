From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Wed, 12 Jul 2017 21:47:18 +0000
Message-ID: <27159.rc127081019@nixpkgs.nixlore.dev>
In-Reply-To: <27159.rc127067073@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev> <27159.rc127067073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159#discussion_r127081019
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -10,9 +10,10 @@ let
>    ruby = cfg.packages.gitlab.ruby;
>    bundler = pkgs.bundler;
>  
> -  gemHome = "${cfg.packages.gitlab.env}/${ruby.gemPath}";
> +  gemHome = "${cfg.packages.gitlab.ruby-env}/${ruby.gemPath}";

There are two envs, a node one and a ruby one. It's easier to call it `ruby-env` to not mess up. Though with the suggestions from @fpletz, I might be able to remove the `node-env` altogether.
