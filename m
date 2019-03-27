From: "rixed" <rixed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.stdint: 0.5.0 -> 0.5.1
Date: Wed, 27 Mar 2019 12:23:19 +0000
Message-ID: <58363.rc269533653@nixpkgs.nixlore.dev>
In-Reply-To: <58363.rc269129626@nixpkgs.nixlore.dev>
References: <58363@nixpkgs.nixlore.dev> <58363.rc269129626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58363#discussion_r269533653
X-GitHub-Login: rixed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/zmq/default.nix b/pkgs/development/ocaml-modules/zmq/default.nix
> @@ -18,9 +18,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  patches = [
> -    ./ocaml-zmq-issue43.patch
> -  ];
> +  patches =
> +    if builtins.compareVersions stdint.version "0.5.1" == -1 then
> +      [ ./ocaml-zmq-issue43.patch ]
> +    else [];

Oh well, sorry that I need to be micromanaged like that :)
