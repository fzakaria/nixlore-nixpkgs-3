From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Sat, 07 Dec 2019 16:53:53 +0000
Message-ID: <75138.rc355131858@nixpkgs.nixlore.dev>
In-Reply-To: <75138.patch.632c4f2c9ba1@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.patch.632c4f2c9ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r355131858
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    meson
> +    gobject-introspection
> +    ninja
> +    wrapGAppsHook
> +    pkgconfig
> +    vala
> +
> +    python3Packages.pygobject3 # otherwise pkgconfig can't find it

This should go to `buildInputs` as it is runtime dependency still. (Even though it is included into the package through different means.)
