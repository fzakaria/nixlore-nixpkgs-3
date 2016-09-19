From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libagar: init at 1.5
Date: Mon, 19 Sep 2016 00:26:08 +0000
Message-ID: <18070.rc79319047@nixpkgs.nixlore.dev>
In-Reply-To: <18070.patch.afa4138a606d@nixpkgs.nixlore.dev>
References: <18070@nixpkgs.nixlore.dev> <18070.patch.afa4138a606d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18070#discussion_r79319047
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libagar/default.nix b/pkgs/development/libraries/libagar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +let
> +  srcs = import ./srcs.nix { inherit fetchurl; };
> +in
> +stdenv.mkDerivation rec {
> +  name = "libagar-${version}";
> +  version = srcs.version;

`inherit (srcs) version src` looks cleaner. Then you could also inline the `import`
