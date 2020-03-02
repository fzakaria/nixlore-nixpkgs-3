From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glimpse: init at 0.1.2
Date: Mon, 02 Mar 2020 22:39:41 +0000
Message-ID: <81563.rc386694660@nixpkgs.nixlore.dev>
In-Reply-To: <81563.patch.5c581ac9888a@nixpkgs.nixlore.dev>
References: <81563@nixpkgs.nixlore.dev> <81563.patch.5c581ac9888a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81563#discussion_r386694660
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/glimpse/default.nix b/pkgs/applications/graphics/glimpse/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +  inherit (python2Packages) pygtk wrapPython python;
> +in stdenv.mkDerivation rec {
> +  pname = "glimpse";
> +  version = "0.1.2";
> +
> +  outputs = [ "out" "dev" ];
> +
> +  src = fetchTarball {

We probably should not use `fetchTarball` directly but use `fetchurl` instead.
