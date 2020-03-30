From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-gnutella: 1.1.14 -> 1.1.15
Date: Mon, 30 Mar 2020 09:13:46 +0000
Message-ID: <83067.rc400040528@nixpkgs.nixlore.dev>
In-Reply-To: <83067.patch.98f5d0574f94@nixpkgs.nixlore.dev>
References: <83067@nixpkgs.nixlore.dev> <83067.patch.98f5d0574f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83067#discussion_r400040528
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/gtk-gnutella/default.nix b/pkgs/tools/networking/p2p/gtk-gnutella/default.nix
> @@ -1,37 +1,59 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace Makefile.SH --replace "@exit 0" "@echo done"
> -  '';
> -
> -  nativeBuildInputs = [ bison desktop-file-utils gettext pkgconfig ];
> -  buildInputs = [ binutils glib gnutls gtk2 libbfd libxml2 zlib ];
> +  buildInputs = [
> +    binutils

This likely needs to be in `nativeBuildInputs`. However we already have binutils in our stdenv. So that we can remove this as well.
