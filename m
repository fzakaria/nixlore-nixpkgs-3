From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqalculate: 3.5.0 -> 3.6.0
Date: Mon, 09 Dec 2019 09:25:44 +0000
Message-ID: <75264.r328780442@nixpkgs.nixlore.dev>
In-Reply-To: <75264@nixpkgs.nixlore.dev>
References: <75264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75264#pullrequestreview-328780442
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Regression in two packages:

Result of `nix-review pr 75264`

  2 package failed to build:
- nasc (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - qalculate-gtk (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)

  16 package were build:
- kde-cli-tools (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - kdeplasma-addons (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - kdev-php (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - kdev-python (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - kdevelop (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - kdevelop-unwrapped (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - kmenuedit (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - krohnkite (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - kwin-tiling (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - libqalculate (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - plasma5.khotkeys (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - plasma-desktop (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - plasma-workspace (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - powerdevil (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - systemsettings (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)
  - wacomtablet (libsForQt512.khotkeys ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,plasma5.systemsettings)

---
```console
builder for '/nix/store/kaq18f3yyq3dxyn5hkqj35h5xq4fsl7c-nasc-0.5.4.drv' failed with exit code 2; last 10 log lines:
  In file included from /nix/store/zf063w3rz9rh4n2ljcfk4i8md4ba5rsz-gcc-8.3.0/include/c++/8.3.0/iostream:39,
                   from /nix/store/ryww0457qzaxdy21plpiglhxi8ks01z6-libqalculate-3.6.0-dev/include/libqalculate/includes.h:29,
                   from /nix/store/ryww0457qzaxdy21plpiglhxi8ks01z6-libqalculate-3.6.0-dev/include/libqalculate/qalculate.h:15,
                   from /build/source/libqalculatenasc/QalculateNasc.cc:2:
  /nix/store/zf063w3rz9rh4n2ljcfk4i8md4ba5rsz-gcc-8.3.0/include/c++/8.3.0/ostream:590:5: note:   'std::endl'
       endl(basic_ostream<_CharT, _Traits>& __os)
       ^~~~
  make[2]: *** [libqalculatenasc/CMakeFiles/qalculatenasc.dir/build.make:63: libqalculatenasc/CMakeFiles/qalculatenasc.dir/QalculateNasc.cc.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:155: libqalculatenasc/CMakeFiles/qalculatenasc.dir/all] Error 2
  make: *** [Makefile:130: all] Error 2


builder for '/nix/store/bad8711jmipd25lfr3pf7gbwzwb4w0xg-qalculate-gtk-3.5.0.drv' failed with exit code 2; last 10 log lines:
                                           ^~~~~~~~~~
  callbacks.cc:27177:41: note: suggested alternative: 'resultview'
       setResult(NULL, true, false, false, result_mod);
                                           ^~~~~~~~~~
                                           resultview
  make[2]: *** [Makefile:519: callbacks.o] Error 1
  make[2]: Leaving directory '/build/source/src'
  make[1]: *** [Makefile:442: all-recursive] Error 1
  make[1]: Leaving directory '/build/source'
  make: *** [Makefile:374: all] Error 2
```
