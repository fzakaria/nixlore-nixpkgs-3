From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Sat, 02 Jun 2018 12:44:57 +0000
Message-ID: <41365.c394084938@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#issuecomment-394084938
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is our Xorg packages more granular in some way to other distributions?

Not sure, but other distributions often omit transitive dependencies from packages’ dependency list. Nix needs to list all dependencies that are not propagated from other dependencies.

Though some of the dependencies might no longer be needed, for example `dbus-glib` is not (it was replaced by `glib` and `dbus`).

> Do we need include API documentation generation for the package? As a general rule, do we include developer-related documentation.

Having a developer documentation is preferred, we use a `devdoc` output for that. Unfortunately, building it is often not trivial so packagers do not bother with it.

> Since I would include D-Bus:
> Is this really needed:

meson does not use `configureFlags`. The corresponding thing would be [`dbus_daemon` flag](https://gitlab.gnome.org/GNOME/at-spi2-core/blob/432e2ab84a4f0e14e3f6066792635842e0846a86/meson_options.txt#L5-8), but it is not needed since `dbus-daemon` is [auto-detected](https://gitlab.gnome.org/GNOME/at-spi2-core/blob/432e2ab84a4f0e14e3f6066792635842e0846a86/bus/meson.build#L42-48).
