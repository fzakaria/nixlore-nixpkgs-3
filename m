From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Wed, 12 Jul 2017 20:46:05 +0000
Message-ID: <27159.rc127067073@nixpkgs.nixlore.dev>
In-Reply-To: <27159.patch.0c7c421baa25@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev> <27159.patch.0c7c421baa25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159#discussion_r127067073
X-GitHub-Login: afrepues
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

Why this change? Shouldn't this be in a separate commit?
