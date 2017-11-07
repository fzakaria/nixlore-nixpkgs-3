From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP:Refactor Idris packaging infrastructure
Date: Tue, 07 Nov 2017 18:04:16 +0000
Message-ID: <31327.rc149454554@nixpkgs.nixlore.dev>
In-Reply-To: <31327.patch.947e7d80b41d@nixpkgs.nixlore.dev>
References: <31327@nixpkgs.nixlore.dev> <31327.patch.947e7d80b41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31327#discussion_r149454554
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/default.nix b/pkgs/development/idris-modules/default.nix
> @@ -25,22 +25,35 @@
> [...]
> -    files = builtins.filter (n: n != "default") (pkgs.lib.mapAttrsToList (name: type: let
> -      m = builtins.match "(.*)\\.nix" name;
> -    in if m == null then "default" else builtins.head m) (builtins.readDir ./.));
> -  in (builtins.listToAttrs (map (name: {
> -    inherit name;
> -
> -    value = callPackage (./. + "/${name}.nix") {};
> -  }) files)) // {

We can certainly clean this up/document it more, but :-1: for me on removing the autodiscovery.
