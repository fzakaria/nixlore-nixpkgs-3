From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: fix gtk wrapper
Date: Wed, 06 May 2020 12:12:09 +0000
Message-ID: <86960.r406550058@nixpkgs.nixlore.dev>
In-Reply-To: <86960@nixpkgs.nixlore.dev>
References: <86960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86960#pullrequestreview-406550058
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff and result LGTM now :)
@worldofpeace are you ok with the current version as well?

---

#### And to keep a record of the current state:

Old wrapper:
```
#! /nix/store/kgp3vq8l9yb8mzghbw83kyr3f26yqvsz-bash-4.4-p23/bin/bash -e
export PATH='/nix/store/djkyx5ibn9fnsnh6kl39a37im0fah1dx-swaybg-1.0/bin'${PATH:+':'}$PATH
export GIO_EXTRA_MODULES='/nix/store/4fq6w7ksq1dba80sxpdgzrxpd46kdjgq-dconf-0.36.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GIO_EXTRA_MODULES='/nix/store/4fq6w7ksq1dba80sxpdgzrxpd46kdjgq-dconf-0.36.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
exec -a "$0" "/nix/store/ab7wxprzwk93zwcd2zpi5wf8y2il2gyl-sway-1.4/bin/.sway-wrapped"  "$@"
```

Diff to the new wrapper:
```diff
-exec -a "$0" "/nix/store/ab7wxprzwk93zwcd2zpi5wf8y2il2gyl-sway-1.4/bin/.sway-wrapped"  "$@"
+export GDK_PIXBUF_MODULE_FILE='/nix/store/d0r5r3zcjipx1qxqxmf1mqzwbay04vq3-librsvg-2.48.2/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
+export XDG_DATA_DIRS='/nix/store/6yrlycwcnxlgg6bkhq4jvwmahyrj00id-gtk+3-3.24.17/share/gsettings-schemas/gtk+3-3.24.17:/nix/store/78x2nyfhhili5ijd6l74z3flj63p92s0-gsettings-desktop-schemas-3.36.0/share/gsettings-schemas/gsettings-desktop-schemas-3.36.0'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
+export XDG_DATA_DIRS='/nix/store/sc216i8nxdw9c2j4jzspgza0xy09allw-sway-1.4/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
+exec -a "$0" "/nix/store/sc216i8nxdw9c2j4jzspgza0xy09allw-sway-1.4/bin/.sway-wrapped"  "$@"
```

Reviewed-by: primeos <primeos@users.noreply.github.com>
