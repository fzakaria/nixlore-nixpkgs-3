From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gitlab: 11.10.8 -> 12.0.3
Date: Wed, 10 Jul 2019 16:34:34 +0000
Message-ID: <64550.rc302162625@nixpkgs.nixlore.dev>
In-Reply-To: <64550.patch.55896125990c@nixpkgs.nixlore.dev>
References: <64550@nixpkgs.nixlore.dev> <64550.patch.55896125990c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64550#discussion_r302162625
X-GitHub-Login: flokli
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

```suggestion
      let x = import (gemdir + "/gemset.nix");
```
