From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Tue, 19 Sep 2017 01:21:15 +0000
Message-ID: <29392.c330400323@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-330400323
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed epiphany then got stuck on gnome-shell for a while. Turns out meson build hook changes the directory so the preBuild hook needs to look one level up.

Now all derivations requiring meson should build and be wrapped correctly – well except for polari, that will require further debugging (see [above](https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-329999871)).

Edit: Everything looks green except for gpaste, which for some reason cannot find mutter-clutter, even though mutter, which contains that pc file is in build depends.

```
checking for mutter-clutter-0 gjs-1.0 >= 1.48.0... no
configure: error: Package requirements (mutter-clutter-0 gjs-1.0 >= 1.48.0) were not met:

No package 'mutter-clutter-0' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables JS_EXTENSION_CFLAGS
and JS_EXTENSION_LIBS to avoid the need to call pkg-config.
```

Edit2: GPaste 3.26 was released 3 days ago, which fixes compatibility with GNOME 3.26.

Also Bijiben does not build with the new tracker. I am marking it as broken since it was pretty buggy anyway.

Edit3: There is something weird happening with intltool in spice-gtk, for now it is building without gettext support.

Edit4: Apparently gnome-font-viewer will release 3.26 soon, we are not done yet.

Edit5: It was actually already released. And now it is packaged too. Commence testing!

Edit6: GNOME Shell immediately sigtraps on missing gsettings schemas.
