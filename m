From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gitlab: 11.10.8 -> 12.0.3
Date: Thu, 11 Jul 2019 13:40:57 +0000
Message-ID: <64550.rc302548408@nixpkgs.nixlore.dev>
In-Reply-To: <64550.rc302162625@nixpkgs.nixlore.dev>
References: <64550@nixpkgs.nixlore.dev> <64550.rc302162625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64550#discussion_r302548408
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
> @@ -4,11 +4,24 @@
> [...]
>  let
> -  rubyEnv = bundlerEnv {
> +  rubyEnv = bundlerEnv rec {
>      name = "gitlab-env-${version}";
>      inherit ruby;
>      gemdir = ./rubyEnv- + "${if gitlabEnterprise then "ee" else "ce"}";
> +    gemset =
> +      let x = import "${gemdir}/gemset.nix";

Sorry for maybe offtopic, but do you know why? I don't understand it.
