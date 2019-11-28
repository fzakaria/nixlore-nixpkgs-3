From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akira-unstable: init at 2019-10-12
Date: Thu, 28 Nov 2019 15:37:55 +0000
Message-ID: <74332.rc351843896@nixpkgs.nixlore.dev>
In-Reply-To: <74332.patch.f5257359d879@nixpkgs.nixlore.dev>
References: <74332@nixpkgs.nixlore.dev> <74332.patch.f5257359d879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74332#discussion_r351843896
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/akira/default.nix b/pkgs/applications/graphics/akira/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = "cab952dee4591b6bde34d670c1f853f5a3ff6b19";
> +    sha256 = "1fp3a79hkh6xwwqqdrx4zqq2zhsm236c6fhhl5f2nmi108yxz04q";
> +  };
> +
> +  nativeBuildInputs = [ desktop-file-utils meson ninja pkgconfig vala_0_40 wrapGAppsHook ];
> +  buildInputs = [
> +    appstream-glib cairo glib goocanvas2 gtk3 gtksourceview3
> +    json-glib libarchive libgee libxml2 meson pantheon.granite python3

I don't think meson is going to be a runtime dependency here. No other references to python3 too
* https://github.com/akiraux/Akira/search?q=python3&unscoped_q=python3
