From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Mon, 18 Dec 2017 01:41:16 +0000
Message-ID: <31094.rc157388707@nixpkgs.nixlore.dev>
In-Reply-To: <31094.rc157388547@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev> <31094.rc157388547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r157388707
X-GitHub-Login: lukateras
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

It's still required by the build system, unfortunately. It isn't pulled into the closure, though. Disabling `gconf` removes it from the closure, but not from the build.
