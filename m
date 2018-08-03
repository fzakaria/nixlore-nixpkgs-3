From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] elasticsearch: use 6.x as default version, remove unsupported releases
Date: Fri, 03 Aug 2018 09:23:50 +0000
Message-ID: <44389.rc207489613@nixpkgs.nixlore.dev>
In-Reply-To: <44389.patch.c9b41aa81f86@nixpkgs.nixlore.dev>
References: <44389@nixpkgs.nixlore.dev> <44389.patch.c9b41aa81f86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44389#discussion_r207489613
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
> @@ -58,8 +58,8 @@ in {
>  
>      package = mkOption {
>        description = "Elasticsearch package to use.";
> -      default = pkgs.elasticsearch2;
> -      defaultText = "pkgs.elasticsearch2";
> +      default = pkgs.elasticsearch;

Note that we can now simplify the module by replacing all `if es5 then ... else ...` expressions with their `then` branches. (Note that `es5` means: version 5 or higher.)
