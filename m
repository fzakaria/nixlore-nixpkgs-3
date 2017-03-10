From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add docFn to lib, to automatically generate documentation for lib functions
Date: Fri, 10 Mar 2017 20:12:21 +0000
Message-ID: <23505.rc105479400@nixpkgs.nixlore.dev>
In-Reply-To: <23505.patch.a801c0bd1a79@nixpkgs.nixlore.dev>
References: <23505@nixpkgs.nixlore.dev> <23505.patch.a801c0bd1a79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23505#discussion_r105479400
X-GitHub-Login: ericsagnes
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

The `fn-docs.nix` -> function docbook conversion is simple enough so it could be done in plain nix instead of using ruby. That will also remove the need of the json conversion.
Nit: `options.json` `options-db.xml` copy paste miss? :)
