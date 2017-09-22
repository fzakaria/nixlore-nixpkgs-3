From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Fri, 22 Sep 2017 12:58:04 +0000
Message-ID: <29392.c331439344@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-331439344
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the problem is caused during gir build:

```shell
$ strings (dirname (readlink (which polari)))/../lib/polari/girepository-1.0/Polari-1.0.typelib | head
GOBJ
METADATA
TelepathyGLib-0.12|Gtk-3.0|Gio-2.0
Polari
/nix/store/502850y36ij4g56fhdqqml2qjyldsfx2-polari-3.24.2/lib/polari/libpolari-1.0.so
Room
PolariRoom
polari_room_get_type
account
channel
$ ssh -p 2222 localhost "fish -c 'strings (dirname (readlink (which polari)))/../lib/polari/girepository-1.0/Polari-1.0.typelib | head'"
set: Tried to change the read-only variable “_”
GOBJ
METADATA
TelepathyGLib-0.12|Gtk-3.0|Gio-2.0
Polari
/nix/store/y0kdjd27rr3qyg7gmifvp2kkm2nh04bg-polari-3.26.0/lib/libpolari-1.0.so
Room
PolariRoom
polari_room_get_type
account
channel
```

Edit: More and more, it looks like a bug in meson. On Arch, it just generates `libpolari-1.0.so
` as a path https://www.archlinux.org/packages/gnome-unstable/i686/polari/

Edit2: Looks like g-ir-scanner uses relative paths by default and we [patch](https://github.com/ryanartecona/nixpkgs/blob/fc29fe1d6368e83dc5d1e43b1014f1b9960947c6/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch) it. Since we did not update gobjectIntrospection, the meson – g-ir-scanner interaction seems to be the most likely culprit.
