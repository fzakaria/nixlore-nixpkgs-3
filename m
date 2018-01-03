From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-steam-integration: init at 0.7.2
Date: Wed, 03 Jan 2018 20:48:40 +0000
Message-ID: <33051.rc159523843@nixpkgs.nixlore.dev>
In-Reply-To: <33051.r86486717@nixpkgs.nixlore.dev>
References: <33051@nixpkgs.nixlore.dev> <33051.r86486717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33051#discussion_r159523843
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/linux-steam-integration.nix b/pkgs/games/steam/linux-steam-integration.nix
> @@ -0,0 +1,80 @@
> [...]
> +  steamBinPath = "${stdenv.lib.makeBinPath (with pkgs; [ steam ])}/steam";
> +  zenityBinPath = "${stdenv.lib.makeBinPath (with pkgs; [ gnome3.zenity ])}/zenity";
> +
> +in stdenv.mkDerivation rec {
> +  name = "linux-steam-integration-${version}";
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig git gettext gcc_multi ];
> +  buildInputs = [ pkgs.gtk3 libressl ];

It is better to take `gtk3` as an argument rather than using `gtk3` from the `pkgs` attribute set.
