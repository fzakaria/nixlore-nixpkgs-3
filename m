From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glib: add bin output for gvfs executables
Date: Thu, 05 Apr 2018 22:02:32 +0000
Message-ID: <38486.c379090442@nixpkgs.nixlore.dev>
In-Reply-To: <38486@nixpkgs.nixlore.dev>
References: <38486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38486#issuecomment-379090442
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `gapplication` – used to start D-Bus-activatable applications, sometimes used in `Exec` keys in destktop files as a fallback (see description of [DBusActivatable](https://specifications.freedesktop.org/desktop-entry-spec/1.2/ar01s06.html)), maybe it should be always be in user environment?
* `gdbus` – used for running some services (in my `/nix/store` I found it in `xdg-utils` which use it inside Flatpak and in `gnome3.tracker`, the latter should probably be patched), maybe some people may want to use it access D-Bus from shell scripts
* `gio` – replaces `gvfs-*` commands, some users might want to install them either for scripts or manual usage
* `gdbus-codegen`, `glib-compile-resources`, `glib-genmarshal`, `glib-mkenums` – used during build
* `glib-gettextize` – developers use it for adding gettext support to autotools projects? is it even necessary with gettext 0.19? glib gettext m4 macros are definitely discouraged in favour of uptsream ones
* `gtester`, `gtester-report` – used for running tests (during build? by some autotools macro? meson has its own test runner)
* `gio-querymodules`, `glib-compile-schemas` – usually run after installation to [rebuild caches](https://github.com/NixOS/nixpkgs/issues/1455)
* `gobject-query` – no idea
* `gresource` – debugging `gresource` files created `glib-compile-resources`?
* `gsettings` – editing of GSettings from CLI, some users might want it even if it [does not work very well](https://github.com/NixOS/nixpkgs/issues/33277) with Nix

Based on their usefulness in scripts, I think `gapplication`, `gdbus`, `gio` and `gsettings` should go to `bin`, the rest to `dev`.
