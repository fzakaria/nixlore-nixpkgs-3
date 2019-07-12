From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gitlab: 11.10.8 -> 12.0.3
Date: Fri, 12 Jul 2019 21:06:13 +0000
Message-ID: <64550.rc303149199@nixpkgs.nixlore.dev>
In-Reply-To: <64550.rc302162625@nixpkgs.nixlore.dev>
References: <64550@nixpkgs.nixlore.dev> <64550.rc302162625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64550#discussion_r303149199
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

@Ericson2314

All I can say is that

```
HOME=/homeless-shelter NIX_PATH=nixpkgs=$(pwd) nix-instantiate ./pkgs/top-level/release.nix -A gitlab --option restrict-eval true --option build-timeout 1800 --argstr system thesystem --show-trace
```

does work with the suggested change, but doesn't with what's currently in the PR ;-)
