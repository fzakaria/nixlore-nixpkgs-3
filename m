From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gitlab: 11.10.8 -> 12.0.3
Date: Wed, 10 Jul 2019 15:02:44 +0000
Message-ID: <64550.rc302115247@nixpkgs.nixlore.dev>
In-Reply-To: <64550.rc301951886@nixpkgs.nixlore.dev>
References: <64550@nixpkgs.nixlore.dev> <64550.rc301951886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64550#discussion_r302115247
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
> @@ -1,20 +1,30 @@
> [...]
>  let
> -  rubyEnv = bundlerEnv {
> +  rubyEnv = bundlerEnv rec {
>      name = "gitaly-env";
>      inherit ruby;
>      gemdir = ./.;
> +    gemset =
> +      let x = import "${gemdir}/gemset.nix";

Why in particular?
