From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Do not include helper packages in GNOME closures
Date: Fri, 01 May 2026 01:34:52 +0000
Message-ID: <32293.c4357301006@nixpkgs.nixlore.dev>
In-Reply-To: <32293@nixpkgs.nixlore.dev>
References: <32293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32293#issuecomment-4357301006
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Substantively resolved. The two specific examples both have multi-output splits now:

- `pkgs/development/libraries/gobject-introspection/default.nix:50-56`: `outputs = [ "out" "dev" "devdoc" "man" ]; outputBin = "dev";`
- `pkgs/by-name/ap/appstream-glib/package.nix:31-37`: `outputs = [ "out" "dev" "man" "installedTests" ]; outputBin = "dev";`

`wrapGAppsHook` itself has also been narrowed — it now relies on env vars (`GSETTINGS_SCHEMAS_PATH`, `GI_TYPELIB_PATH`, etc.) populated by individual libraries' runtime-dep hooks, not by sweeping every build dep. Combined with `strictDeps = true` discipline, build-only helpers no longer leak into runtime closures of consumers. Closing.
