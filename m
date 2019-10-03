From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK 3.24.11: pkg-config file has wrong version information
Date: Thu, 03 Oct 2019 08:38:01 +0000
Message-ID: <70308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70308
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `pkg-config --modversion gtk+-3.0` returns “3.24.10” and prevents some packages from building (e.g., “ocamlPackages.lablgtk3”).

This is an upstream bug: https://gitlab.gnome.org/GNOME/gtk/issues/2136

It might be fixed in nixpkgs by applying the following patch: https://gitlab.gnome.org/GNOME/gtk/commit/70c4b66d99f66b9da27ded63f2c26e3c13ce07f8 (not tested).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70308
