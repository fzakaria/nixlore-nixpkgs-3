From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sat, 06 Jan 2018 06:09:08 +0000
Message-ID: <33459.rc160018830@nixpkgs.nixlore.dev>
In-Reply-To: <33459.patch.56e4d8a81ebe@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev> <33459.patch.56e4d8a81ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#discussion_r160018830
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib-networking/default.nix b/pkgs/development/libraries/glib-networking/default.nix
> @@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkgconfig intltool ];
>    propagatedBuildInputs = [ glib gnutls libproxy gsettings_desktop_schemas ];
>  
> +  NIX_LDFLAGS = if stdenv.isDarwin then "-lintl" else null;

You can also use `stdenv.lib.optionalString`.
