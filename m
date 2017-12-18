From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Mon, 18 Dec 2017 01:38:16 +0000
Message-ID: <31094.rc157388547@nixpkgs.nixlore.dev>
In-Reply-To: <31094.patch.61bb8115c5b3@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev> <31094.patch.61bb8115c5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r157388547
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -1,129 +1,141 @@
> [...]
> -    pyEnv
> -    intltool isocodes pkgconfig
> -    gtk2 gtk3 dconf
> -    json_glib
> -    dbus libnotify gobjectIntrospection wayland
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    gconf

Why are you adding `gconf` when it is disabled by `configureFlags`?
