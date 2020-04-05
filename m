From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk-doc cross-refs are often broken
Date: Sun, 05 Apr 2020 02:34:58 +0000
Message-ID: <84308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84308
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk-doc uses fixxref command to correct the paths in the generated HTML files but unfortunately, it is pretty wonky in Nix, especially with multiple outputs.

1. Meson does not pass `--html-dir` to fixxref, while from the comments, it looks like autotools do:

    https://github.com/GNOME/gtk-doc/blob/250a21f24365b6fed6271b5f235307d9fbef5eeb/gtkdoc/fixxref.py#L60

    It seems to assume some `html_dir` is set 

    https://github.com/GNOME/gtk-doc/blob/250a21f24365b6fed6271b5f235307d9fbef5eeb/gtkdoc/fixxref.py#L70

    and when it does not match `$(someprefix)/share/gtk-doc/html`, it must be a local path

    https://github.com/GNOME/gtk-doc/blob/250a21f24365b6fed6271b5f235307d9fbef5eeb/gtkdoc/fixxref.py#L110-L114

    resulting in relative path:

    https://github.com/GNOME/gtk-doc/blob/250a21f24365b6fed6271b5f235307d9fbef5eeb/gtkdoc/fixxref.py#L174

    Will be fixed by https://github.com/mesonbuild/meson/pull/6905

2. It tries to load 

    https://github.com/GNOME/gtk-doc/blob/250a21f24365b6fed6271b5f235307d9fbef5eeb/gtkdoc/fixxref.py#L74

    which just uses `pkg-config` to get the `prefix`

    https://github.com/GNOME/gtk-doc/blob/250a21f24365b6fed6271b5f235307d9fbef5eeb/gtkdoc/common.py#L107

    but we only support gtk-doc files in `devdoc` output.

3. We should introduce `GTKDOC_HTML_PATH` akin to [`GNOME2_PATH`](https://github.com/GNOME/gtk-doc/blob/250a21f24365b6fed6271b5f235307d9fbef5eeb/gtkdoc/fixxref.py#L92) and add it in gtk-doc setup hook so that we do not need to pass `--extra-dirs` to gtk-doc manually as in https://github.com/NixOS/nixpkgs/commit/dead7ec1112aac6d685d963030643eac67fe898f#diff-6aed31279e064aa783456d21745fab0a.

cc @worldofpeace @hedning

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84308
