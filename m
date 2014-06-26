From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Use XQuartz on Darwin
Date: Thu, 26 Jun 2014 20:07:41 +0000
Message-ID: <3101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3101
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm opening this ticket to track my work on getting XQuartz into Nixpkgs for X11 on Darwin.

~~As of writing this, this branch is incredibly chopped up and unstable. I'd would suggest waiting for me to give the thumbs up here before diving in and trying to make any sense of it.~~

Some notes:
- [The XQuartz repo](http://cgit.freedesktop.org/~jeremyhu/xserver/)
- [XQuartz build instructions](http://xquartz.macosforge.org/trac/wiki/DeveloperInfo)
- [Some build scripts](https://xquartz.macosforge.org/trac/browser/trunk)
- The MacPorts Portfile: [1.14.6](https://trac.macports.org/browser/trunk/dports/x11/xorg-server/Portfile?rev=119711), [1.15.1](https://trac.macports.org/browser/trunk/dports/x11/xorg-server/Portfile?rev=120521)
- [MacPorts guide](http://guide.macports.org/)
- The XQuartz project bundles both `xorgserver` (`X`, `Xvfb`, `Xnest`, `Xephyr`, `Xfake`, etc) and the `XQuartz.app` in the same source tree. They must be compiled separately (the `--disable-xquartz --enable-xvfb --enable-xnest --enable-kdrive` configure flags mentioned in the build instructions)
- `xorgserver` (sans `XQuartz.app`) builds fine with `stdenv` (haven't tested that it functions properly yet), while the `XQuartz.app` will only build with `clangStdenv`
- With some minor patches (replacing `clock_gettime`) in `libdrm`, all of `xorgserver`'s dependencies build as-is
- `xinit` needs to be built with `clangStdenv`. Currently, the generated `pkgs/servers/x11/xorg/default.nix` file does not support overriding the stdenv per package, so I'll need to come up with some solution to that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3101
base-commit: 48c5574f5a5caa50358ba8e4837fcadce9f1b375
