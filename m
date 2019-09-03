From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libgdata:_0.17.10_=E2=86=92_0.17.11?=
Date: Tue, 03 Sep 2019 14:43:52 +0000
Message-ID: <67939.rc320312210@nixpkgs.nixlore.dev>
In-Reply-To: <67939.rc320065727@nixpkgs.nixlore.dev>
References: <67939@nixpkgs.nixlore.dev> <67939.rc320065727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67939#discussion_r320312210
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libgdata.nix b/nixos/tests/libgdata.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  machine = { pkgs, ... }: {
> +    environment.systemPackages = with pkgs; [ gnome-desktop-testing ];
> +    # # GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation dummy (GDummyTlsBackend) for ‘gio-tls-backend’
> +    # Bail out! libgdata:ERROR:../gdata/tests/common.c:134:gdata_test_init: assertion failed (child_error == NULL): TLS support is not available (g-tls-error-quark, 0)
> +    services.gnome3.glib-networking.enable = true;
> +    # TODO: remove this once libproxy is wrapped
> +    environment.variables.XDG_DATA_DIRS = [ "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}" ];

Ok https://github.com/NixOS/nixpkgs/pull/67957 is merged, but this would have to go to staging.
So mental note to undo it.
