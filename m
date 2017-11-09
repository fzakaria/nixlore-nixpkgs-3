From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP:Refactor Idris packaging infrastructure
Date: Thu, 09 Nov 2017 23:03:10 +0000
Message-ID: <31327.rc150113308@nixpkgs.nixlore.dev>
In-Reply-To: <31327.rc149454554@nixpkgs.nixlore.dev>
References: <31327@nixpkgs.nixlore.dev> <31327.rc149454554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31327#discussion_r150113308
X-GitHub-Login: mpickering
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

I don't like this style at all, it is too implicit and relied on a false assumption that you want an attribute for every `*.nix` file in a repo. There are not many places in nixpkgs which I could find using it.
