From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3 needs boltd for Thunderbolt 3 support
Date: Mon, 18 Feb 2019 05:46:25 +0000
Message-ID: <55938.c464593687@nixpkgs.nixlore.dev>
In-Reply-To: <55938@nixpkgs.nixlore.dev>
References: <55938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55938#issuecomment-464593687
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, meson sometimes gives incredibly useless error messages. The problem is the build trying to install files in `${udev}` and `${systemd}`, which it looks up through pkgconfig. Adding these fixes these:
```
  PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/user";
  PKG_CONFIG_UDEV_UDEVDIR = "${placeholder "out"}/lib/udev";
```

We'll also need to knock out `scripts/meson-install.sh` as it tries to create a directory in `/var`.

This fixed the build for me:
```nix
  postPatch = ''
    echo '#!/bin/sh' > scripts/meson-install.sh
    patchShebangs tests/test-integration scripts/meson-install.sh
  '';

  PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/user";
  PKG_CONFIG_UDEV_UDEVDIR = "${placeholder "out"}/lib/udev";

```
