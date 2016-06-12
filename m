From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome online accounts segfaults when adding my google account
Date: Sun, 12 Jun 2016 15:26:53 +0000
Message-ID: <15531.c225443376@nixpkgs.nixlore.dev>
In-Reply-To: <15531@nixpkgs.nixlore.dev>
References: <15531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15531#issuecomment-225443376
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. Apparently, the `gnome3_20` packages are only in `nixos-unstable-small`, as of yet: https://github.com/NixOS/nixpkgs-channels/blob/nixos-unstable-small/pkgs/top-level/all-packages.nix#L15560

The daemon working with a manual start, strongly indicates an issue with GNOME environment variables. They are properly set for your user shell, but need to be explicitely set for packages started by `gnome-session`. It's likely about either:
- `GI_TYPELIB_PATH` -- the classpath for gobject classes, the relevant subsystem is gobject-introspection
- `GSETTINGS_SCHEMAS_PATH` -- gsettings is the "registry" of gnome and programs need to find the schemas for registry areas they intend to access.
