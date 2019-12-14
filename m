From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] Another batch of Python 2 removals
Date: Sat, 14 Dec 2019 22:20:22 +0000
Message-ID: <75668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75668
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was digging through `gnome3.gnome-shell`’s build-time closure using `nix-store -q --graph $(nix-instantiate '<nixpkgs>' -A gnome3.gnome-shell) | dijkstra -da $(nix-instantiate '<nixpkgs>' -A python2) | gvpr -c 'N[dist>1000.0]{delete(NULL, $)}' | xdot -` and eliminating Python 2 from derivations referencing it by replacing it with Python 3 whenever possible.

#### Testing

- [x] Built individual packages based against unstable:
    - [x] `farstream`
    - [x] `libevdev`
    - [x] `ninja`
    - [x] `python3.pkgs.anytree`
    - [x] `zenity`
    - [x] `libdbusmenu-gtk3`
    - [x] `xorg.xcbproto`
    - [x] `cacert`
    - [x] `libselinux`
    - [x] `epoxy`
    - [x] `anytree` + `gtk-doc`
        - [x] Build `glib` to test `gtk-doc` working
    - [x] `xorg.libxcb`
    - [x] `fontforge`
    - [x] `libglvnd`
    - [x] `libgit2`
    - [x] `serd`
    - [x] `sord`
    - [x] `sratom`
    - [x] `lv2`
    - [x] `lilv`
    - [x] `fail2ban`
    - [x] `gamin`
    - [x] `gst_all_1.gst-plugins-good`
    - [x] `libgsf`
    - [x] `doxygen`
    - [x] `jbig2dec`
    - [x] `libproxy`
    - [x] `rustc`
    - [x] `cargo`

Some packages were not handled:

* `asciidoc` (`asciidoctor` in Ruby is the new upstream, switch to https://github.com/asciidoc/asciidoc-py3/releases)
* `llvm_7`, `llvm_9` (not sure about bootstrapping)
* `ninja` (Darwin bootstrapping issue https://gist.github.com/GrahamcOfBorg/130aa188dad522a3e0df7ce27006565e)
* `parted` (two tests are failing)
* `spidermonkey_60` (takes too long to build)
* `qtbase` (takes too long to build)
* `libplist` (does not build with Python 3)
* `telepathy-glib` (`telepathy-logger` depends on Python 2)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75668
base-commit: 5aae6ee17fe0a7c698441c8bab6daf50b8dc0af4
