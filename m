From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 11:42:51 +0000
Message-ID: <42325.rc197102458@nixpkgs.nixlore.dev>
In-Reply-To: <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev> <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#discussion_r197102458
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-latex/default.nix b/pkgs/applications/editors/gnome-latex/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +in stdenv.mkDerivation {
> +  name = "gnome-latex-${version}";
> +  src = fetchTarball {
> +    url = "https://gitlab.gnome.org/GNOME/gnome-latex/-/archive/${version}/gnome-latex-${version}.tar.bz2";
> +    sha256 = "17rbwg0v3m0myl797vrynk7wpz1fysp5px45bl7l4fpqwan2vgv8";
> +  };
> +
> +  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";

This should be reported as per https://github.com/NixOS/nixpkgs/issues/36468
