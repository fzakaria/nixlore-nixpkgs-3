From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gst_all_1.gst-plugins-base: Fix building Wayland support (nullglob fail)
Date: Thu, 05 Dec 2019 13:32:24 +0000
Message-ID: <75046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75046
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, generic builder sets `nullglob`, disappearing any flags containing square brackets not resolving to file names (e.g. `mesonFlags = [ "-Dgl_winsys=[x11,wayland]" ];`). This caused the `gl_winsys` flag default to `auto` and, since we were missing `wayland-protocols`, Wayland support was not built.

Fortunately, Meson also supports simple array notation without square brackets, so we can use that. No need to wait for `_structuredAttrs`.

We also no longer set `gl_platform` flag, since passing the default auto value is redundant.

cc @Ma27, @Ericson2314, @globin (https://github.com/NixOS/nixpkgs/pull/72074/commits/d29bcfa324c149fe227468a0b4e7c7826ca38382#r345472380)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75046
base-commit: 734132e55ff334980da7b603f81a8f2bd520d56d
