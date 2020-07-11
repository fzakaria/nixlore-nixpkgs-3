From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swappy: Init at 1.2.1
Date: Sat, 11 Jul 2020 22:35:26 +0000
Message-ID: <81116.rc453241889@nixpkgs.nixlore.dev>
In-Reply-To: <81116.patch.a04e96d9387a@nixpkgs.nixlore.dev>
References: <81116@nixpkgs.nixlore.dev> <81116.patch.a04e96d9387a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81116#discussion_r453241889
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swappy/default.nix b/pkgs/applications/misc/swappy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "swappy";
> +    rev = "v${version}";
> +    sha256 = "13ky6nx6lprsiza62syqrq63i78fcg74lzd9pwa4kabjnqc350j5";
> +  };
> +
> +  nativeBuildInputs = [ glibc.dev ];
> +
> +  buildInputs = [ meson ninja pkgconfig cmake scdoc gio-sharp libnotify gtk pango cairo wayland];

> build time only dependencies are declared in `nativeBuildInputs`
https://nixos.org/nixpkgs/manual/#reviewing-contributions-new-packages

So I guess at least: meson, ninja, pkgconfig, cmake. Not sure about the others.

and it looks like "glibc.dev" can be removed;
