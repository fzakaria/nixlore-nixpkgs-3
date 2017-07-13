From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Thu, 13 Jul 2017 14:01:03 +0000
Message-ID: <27159.rc127224839@nixpkgs.nixlore.dev>
In-Reply-To: <27159.rc127067073@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev> <27159.rc127067073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159#discussion_r127224839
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

I just noticed it just the previous `env` renamed. Would you decide to keep it, I recommend that you add a note about it to the commit message, as that will make it easier to understand.
