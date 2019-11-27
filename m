From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chefdk: fix build
Date: Wed, 27 Nov 2019 11:19:15 +0000
Message-ID: <74314.rc351230837@nixpkgs.nixlore.dev>
In-Reply-To: <74314.rc351220488@nixpkgs.nixlore.dev>
References: <74314@nixpkgs.nixlore.dev> <74314.rc351220488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74314#discussion_r351230837
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/chefdk/default.nix b/pkgs/development/tools/chefdk/default.nix
> @@ -1,7 +1,7 @@
>  { lib, bundlerEnv, bundlerUpdateScript, ruby_2_4, perl, autoconf }:
>  
>  bundlerEnv {
> -  pname = "chef-dk";
> +  name = "chef-dk-2.4.17";

Because, somehow it breaks if it uses buildEnv: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/bundler-env/default.nix#L38-L60
