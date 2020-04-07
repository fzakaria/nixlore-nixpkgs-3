From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shortwave: init at 1.0.1
Date: Tue, 07 Apr 2020 02:39:18 +0000
Message-ID: <83163.rc404502622@nixpkgs.nixlore.dev>
In-Reply-To: <83163.patch.a74ecff70a39@nixpkgs.nixlore.dev>
References: <83163@nixpkgs.nixlore.dev> <83163.patch.a74ecff70a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83163#discussion_r404502622
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/shortwave/default.nix b/pkgs/applications/audio/shortwave/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cargo desktop-file-utils gettext glib meson ninja pkgconfig
> +    python3 rustc wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    dbus gdk-pixbuf gtk3 libhandy openssl sqlite

It works because gtk3 propagates `glib` but `glib` should be here as well:

https://gitlab.gnome.org/World/Shortwave/-/blob/c3b47d7fcd5b2f0f1324f6668c58db843cc8e6bb/meson.build#L12-13
