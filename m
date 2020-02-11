From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.xapps: move gobject-introspection to buildInputs
Date: Tue, 11 Feb 2020 00:36:08 +0000
Message-ID: <79780.r356362777@nixpkgs.nixlore.dev>
In-Reply-To: <79780@nixpkgs.nixlore.dev>
References: <79780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79780#pullrequestreview-356362777
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since the bindings are generated using `g-ir-*` tools, this needs to be in `nativeBuildInputs`. If this project also links against `libgirepository-1.0.so` or depends on one of the typelibs shipped along, then it should go to `buildInputs` as well.

Could you mention the reason in the commit message?

Also the message is confusing, as gobject (GLib’s object system) ≠ gobject-introspection (set of tooling for introspecting libraries based on GObject and generating bindable typelib libraries from the introspected data). To add to the confusion, `gobject-introspection` package also does provide typelibs for glib (including `GObject-2.0.typelib`).
