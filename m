From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 239.20190110 -> 239.20190219
Date: Tue, 19 Feb 2019 22:17:04 +0000
Message-ID: <56071.c465333536@nixpkgs.nixlore.dev>
In-Reply-To: <56071@nixpkgs.nixlore.dev>
References: <56071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56071#issuecomment-465333536
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails locally, probably an unrelated issue.

```
⇒  nix-build -I nixpkgs=. -A systemd
these derivations will be built:
  /nix/store/q414ay3n4g7302dhi4hkpry2b7d6hmyf-libxml2+py-2.9.9.drv
  /nix/store/0fcx4gfanq8cyp5ik7l6669rg5anzv23-gnome-doc-utils-0.20.10.drv
  /nix/store/15z6w9dc1a2z3ipd6jp3d17llqs6d0hy-itstool-2.0.2.drv
  /nix/store/0hx3w8aldz57s9r39vxx2i7ld6yln1yp-gtk-doc-1.29.drv
  /nix/store/g50v33ab1xdxnxhs15apb065nv1m034i-python3.7-lxml-4.2.6.drv
  /nix/store/bsa2ijcqyffrfsdab3d2gjhq0kma1iib-python3-3.7.2-env.drv
  /nix/store/c7yfl67vx8d6ialsysqx493c6y5sf3ly-shadow-4.6.drv
  /nix/store/f947inybkxf7ldl7ysqc47z653dlkazk-util-linux-2.33.1.drv
  /nix/store/p3zzpkh79d4vip0d3vjxhvl0s414yd4f-meson-0.49.1.drv
  /nix/store/xlk7j4sz25wz1nrh9gg1nqmw83nv3i96-ninja-1.9.0.drv
  /nix/store/c0pgsya51rhp97ihk5zbi8m9d732938h-glib-2.58.2.drv
  /nix/store/lab29ppyw0vs4b4qc141jj27za24g9r1-docbook-xml-4.2.drv
  /nix/store/7ykbzmm31jszfpbn8ylwg5nj4kjk64gd-systemd-239.20190219.drv
building '/nix/store/lab29ppyw0vs4b4qc141jj27za24g9r1-docbook-xml-4.2.drv'...
building '/nix/store/p3zzpkh79d4vip0d3vjxhvl0s414yd4f-meson-0.49.1.drv'...
building '/nix/store/xlk7j4sz25wz1nrh9gg1nqmw83nv3i96-ninja-1.9.0.drv'...
building '/nix/store/g50v33ab1xdxnxhs15apb065nv1m034i-python3.7-lxml-4.2.6.drv'...
building '/nix/store/q414ay3n4g7302dhi4hkpry2b7d6hmyf-libxml2+py-2.9.9.drv'...
Path /nix/store/vdpzi7q32nkkr6bmka7cwhlr5p26pga1-libxml2-2.9.9-dev/bin/xml2-config is a file and can't be merged into an environment using pkgs.buildEnv! at /nix/store/hafzskpwv85wsz1f8c2ps6n5a87khac7-builder.pl line 88.
builder for '/nix/store/q414ay3n4g7302dhi4hkpry2b7d6hmyf-libxml2+py-2.9.9.drv' failed with exit code 2
cannot build derivation '/nix/store/0fcx4gfanq8cyp5ik7l6669rg5anzv23-gnome-doc-utils-0.20.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0hx3w8aldz57s9r39vxx2i7ld6yln1yp-gtk-doc-1.29.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c0pgsya51rhp97ihk5zbi8m9d732938h-glib-2.58.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c7yfl67vx8d6ialsysqx493c6y5sf3ly-shadow-4.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7ykbzmm31jszfpbn8ylwg5nj4kjk64gd-systemd-239.20190219.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7ykbzmm31jszfpbn8ylwg5nj4kjk64gd-systemd-239.20190219.drv' failed
```

Lets see what ofBorg says.

@GrahamcOfBorg build systemd
