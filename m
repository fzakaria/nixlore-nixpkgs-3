From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Mon, 01 Jan 2018 16:22:28 +0000
Message-ID: <33270.rc159158954@nixpkgs.nixlore.dev>
In-Reply-To: <33270.r86063361@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev> <33270.r86063361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#discussion_r159158954
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/libdazzle/default.nix b/pkgs/desktops/gnome-3/misc/libdazzle/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  name = "libdazzle-${version}";
> +
> +  buildInputs = [ glib gtk3 ];
> +  nativeBuildInputs = [ ninja meson pkgconfig vala ];
> +
> +  enableParallelBuilding = true;

Derivations using meson are built in parallel by default: #32271
