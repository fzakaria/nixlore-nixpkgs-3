From: "Greg Burd" <greg@burd.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hylki: init at 1.43.1
Date: Sat, 10 Oct 2026 02:54:05 +0000
Message-ID: <572329.patch.b810c94b5670@nixpkgs.nixlore.dev>
In-Reply-To: <572329@nixpkgs.nixlore.dev>
References: <572329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572329/commits/b810c94b5670ccac9b259b87b7e0f2054c13133a
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hylki is a GNOME-native email client written in Rust against GTK4,
libadwaita and relm4. Upstream: https://hyprlab.co/hylki/

Built from source rather than upstream's Fedora RPM or Flatpaks. It is a
plain cargo build despite the GNOME stack, with a build.rs that calls
glib_build_tools::compile_resources three times for the icon,
sender-logo and notification-sound gresource bundles -- hence glib in
nativeBuildInputs. wrapGAppsHook4 is required: a GTK4/libadwaita app
aborts at startup without GSETTINGS_SCHEMA_DIR and the GIO module path.

preCheck points XDG_DATA_DIRS at shared-mime-info because two tests
resolve attachment MIME types through the shared MIME database and
otherwise see application/octet-stream where application/pdf is
expected. With the database present the suite is clean: 665 passed, 0
failed, 20 ignored upstream.

No versionCheckHook: hylki accepts no --version/-v flag (it is a GTK
application whose only option parsing is GApplication's), so the hook
has nothing to match against.

The licence is AGPL-3.0-or-later (upstream Cargo.toml), so the meta uses
lib.licenses.agpl3Plus.

Also adds a maintainer entry for gburd.

Assisted-by: Claude Opus 4.8
---
[nixlore: this commit changes 54893 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/b810c94b5670ccac9b259b87b7e0f2054c13133a.patch
