From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-tour: init at 0.0.1
Date: Sun, 23 Feb 2020 12:07:51 +0000
Message-ID: <80323.rc382998282@nixpkgs.nixlore.dev>
In-Reply-To: <80323.rc382952425@nixpkgs.nixlore.dev>
References: <80323@nixpkgs.nixlore.dev> <80323.rc382952425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80323#discussion_r382998282
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-tour/default.nix b/pkgs/desktops/gnome-3/core/gnome-tour/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    python3
> +  ];
> +
> +  buildInputs = [
> +    gtk3
> +    glib
> +    gdk-pixbuf
> +    gettext

It would use the one from glibc on Linux if the feature is enabled:

https://github.com/Koka/gettext-rs/blob/a45ddb41d19e305b99211309bcac32f7fdbef1e8/gettext-sys/build.rs#L65-L82

It is not enabled by default:

https://github.com/Koka/gettext-rs/blob/a45ddb41d19e305b99211309bcac32f7fdbef1e8/gettext-sys/Cargo.toml#L13-L14
https://github.com/Koka/gettext-rs/blob/a45ddb41d19e305b99211309bcac32f7fdbef1e8/Cargo.toml#L22-L23

but fortunately gnome-tour does enable it:

https://gitlab.gnome.org/GNOME/gnome-tour/-/blob/5dc5ec9d47ab739ff1f2a5c1a732aa7e5483e400/Cargo.toml#L13
