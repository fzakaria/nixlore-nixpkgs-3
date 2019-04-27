From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnotify: 0.7.7 -> 0.7.8
Date: Sat, 27 Apr 2019 15:35:48 +0000
Message-ID: <59074.rc279158824@nixpkgs.nixlore.dev>
In-Reply-To: <59074.patch.f1ad53b26790@nixpkgs.nixlore.dev>
References: <59074@nixpkgs.nixlore.dev> <59074.patch.f1ad53b26790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59074#discussion_r279158824
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnotify/default.nix b/pkgs/development/libraries/libnotify/default.nix
> @@ -1,22 +1,34 @@
> [...]
> +    # disable tests as we don't need to depend on gtk+(2/3)
> +    "-Dtests=false"
> +    "-Ddocbook_docs=disabled"
> +    "-Dgtk_doc=false"
> +  ];
>  
> -  nativeBuildInputs = [ pkgconfig autoreconfHook gobject-introspection ];
> +  patches = stdenv.lib.optional stdenv.hostPlatform.isDarwin ./no-version-script.patch;

can we fetchpatch from https://gitlab.gnome.org/GNOME/libnotify/commit/55eb69247fe2b479ea43311503042fc03bf4e67d.patch (with a comment linking to https://gitlab.gnome.org/GNOME/libnotify/merge_requests/9) instead?
