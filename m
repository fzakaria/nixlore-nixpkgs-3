From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hammer - new package
Date: Tue, 28 Oct 2014 10:05:05 +0000
Message-ID: <4694.c60732853@nixpkgs.nixlore.dev>
In-Reply-To: <4694@nixpkgs.nixlore.dev>
References: <4694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4694#issuecomment-60732853
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I believe it is:

```
[stewart@rivergod:/tmp/nix-shell-hammer]$ nix-shell /home/stewart/nixdev/nixpkgs -A hammer

[nix-shell:/tmp/nix-shell-hammer]$ echo $PKG_CONFIG_PATH
/home/stewart/.nix-profile/lib/pkgconfig:/nix/var/nix/profiles/default/lib/pkgconfig:/run/current-system/sw/lib/pkgconfig:/nix/store/xyb4p3di6zd4k77g92dp2a697wy4b4dw-glib-2.40.0/lib/pkgconfig:/nix/store/6jvr2bi18p8dvgmw9l4akicd5ww4l0gq-pcre-8.35/lib/pkgconfig:/nix/store/9ikh5ifbi15iq2d9kcgmg28kzzzw2jx1-zlib-1.2.8/lib/pkgconfig:/nix/store/by51b7f4rph8q6gf3g0i3dm0vyb20jhb-libffi-3.0.13/lib/pkgconfig:/nix/store/6l1bvljpy8gazlsw2aw9skwwp4pmvyxw-python-2.7.8/lib/pkgconfig

[nix-shell:/tmp/nix-shell-hammer]$ ls /nix/store/xyb4p3di6zd4k77g92dp2a697wy4b4dw-glib-2.40.0/lib/pkgconfig
gio-2.0.pc       glib-2.0.pc     gmodule-export-2.0.pc     gobject-2.0.pc
gio-unix-2.0.pc  gmodule-2.0.pc  gmodule-no-export-2.0.pc  gthread-2.0.pc
```

The file I need is `glib-2.0.pc`
