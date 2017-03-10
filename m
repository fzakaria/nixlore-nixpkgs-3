From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add docFn to lib, to automatically generate documentation for lib functions
Date: Fri, 10 Mar 2017 23:32:51 +0000
Message-ID: <23505.rc105510679@nixpkgs.nixlore.dev>
In-Reply-To: <23505.rc105479400@nixpkgs.nixlore.dev>
References: <23505@nixpkgs.nixlore.dev> <23505.rc105479400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23505#discussion_r105510679
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -3,6 +3,10 @@ let
>    lib = pkgs.lib;
>    sources = lib.sourceFilesBySuffices ./. [".xml"];
>    sources-langs = ./languages-frameworks;
> +  libDocJSON = builtins.toFile "options.json" (builtins.toJSON (import ./fn-docs.nix));
> +  libDocBook= pkgs.runCommand "options-db.xml" {} ''
> +    ${pkgs.ruby}/bin/ruby ${./lib2docbook.rb} < ${libDocJSON} > $out
> +  '';

All fixed in https://github.com/NixOS/nixpkgs/pull/23505/commits/a801c0bd1a796a21c0399d823f8a6bfb9d63009e. Thanks!
