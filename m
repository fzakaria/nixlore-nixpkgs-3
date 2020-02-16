From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: switch to Meson build and update deps
Date: Sun, 16 Feb 2020 19:56:12 +0000
Message-ID: <80293.rc379928716@nixpkgs.nixlore.dev>
In-Reply-To: <80293.patch.3388643b8e72@nixpkgs.nixlore.dev>
References: <80293@nixpkgs.nixlore.dev> <80293.patch.3388643b8e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80293#discussion_r379928716
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
> @@ -9,23 +18,16 @@ stdenv.mkDerivation rec {
> [...]
> -
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ libftdi pciutils ];
> -
> -  preConfigure = "export PREFIX=$out";
> +  nativeBuildInputs = [ meson pkgconfig ninja ];
> +  buildInputs = [ libftdi1 libusb1 pciutils ];
> +  enableParallelBuilding = true;

Meson builds in parallel by default.
