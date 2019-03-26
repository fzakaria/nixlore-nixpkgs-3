From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.stdint: 0.5.0 -> 0.5.1
Date: Tue, 26 Mar 2019 14:25:07 +0000
Message-ID: <58363.rc269129626@nixpkgs.nixlore.dev>
In-Reply-To: <58363.patch.73825db4ea53@nixpkgs.nixlore.dev>
References: <58363@nixpkgs.nixlore.dev> <58363.patch.73825db4ea53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58363#discussion_r269129626
X-GitHub-Login: vbgl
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

Please remove the patch, as it is no longer needed.
