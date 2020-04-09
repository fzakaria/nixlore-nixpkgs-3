From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gnome shell 3.36.1
Date: Thu, 09 Apr 2020 20:16:25 +0000
Message-ID: <84792.rc406452483@nixpkgs.nixlore.dev>
In-Reply-To: <84792.patch.b5fd24e70739@nixpkgs.nixlore.dev>
References: <84792@nixpkgs.nixlore.dev> <84792.patch.b5fd24e70739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84792#discussion_r406452483
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-shell/default.nix b/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
> @@ -48,51 +50,26 @@ in stdenv.mkDerivation rec {
> [...]
> -    # https://gitlab.gnome.org/GNOME/gnome-shell/issues/2449
> -    (fetchpatch {
> -      url = "https://gitlab.gnome.org/GNOME/gnome-shell/commit/766288eec1bd3bd50dfc4ddf410c2b507187e603.patch";
> -      sha256 = "Cp6xLohCM0gmMxtyYjSukS2oV60Khmxf4iQd9EDAlIc=";
> -    })
> +    # Use absolute path for libshew installation to make our patched gobject-introspection
> +    # aware of the location to hardcode in the generated GIR file.
> +    ./shew-gir-path.patch

I think you forgot to commit this.
