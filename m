From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloc: fix build
Date: Wed, 01 Nov 2017 22:49:40 +0000
Message-ID: <31106.c341266441@nixpkgs.nixlore.dev>
In-Reply-To: <31106@nixpkgs.nixlore.dev>
References: <31106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31106#issuecomment-341266441
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All projects with the same sourceRoot pattern that are likely to be broken by c3255fe8ec326d2c8fe9462d49ed83aa64d3e68f:
```
applications/audio/puddletag/default.nix:17:  sourceRoot = "${pname}-v${version}-src/source";
applications/graphics/nomacs/default.nix:33:  sourceRoot = "${name}-src/ImageLounge";
applications/graphics/screencloud/default.nix:46:  sourceRoot = "screencloud-v${version}-src/screencloud";
applications/networking/instant-messengers/pidgin-plugins/pidgin-skypeweb/default.nix:14:  sourceRoot = "skype4pidgin-${version}-src/skypeweb";
applications/science/misc/golly/default.nix:23:  sourceRoot="${name}-src/gui-wx/configure";
development/libraries/bobcat/default.nix:19:  sourceRoot = "bobcat-${version}-src/bobcat";
development/libraries/cxxtest/default.nix:16:  sourceRoot = "${name}-src/python";
development/libraries/openvdb/default.nix:19:  sourceRoot = "openvdb-v${version}-src/openvdb";
development/tools/build-managers/icmake/default.nix:14:  sourceRoot = "icmake-${version}-src/icmake";
development/tools/misc/yodl/default.nix:18:  sourceRoot = "yodl-${version}-src/yodl";
development/tools/parsing/flexc++/default.nix:14:  sourceRoot = "flexcpp-${version}-src/flexc++";
os-specific/linux/jool/cli.nix:12:  sourceRoot = "Jool-v${sourceAttrs.version}-src/usr";
servers/http/apache-modules/tomcat-connectors/default.nix:13:  sourceRoot = "${name}-src/native";
tools/cd-dvd/unetbootin/default.nix:15:  sourceRoot = "${name}-src/src/unetbootin";
tools/compression/zstdmt/default.nix:14:  sourceRoot = "zstdmt-v${version}-src/unix";
tools/misc/cloc/default.nix:14:  sourceRoot = "cloc-${version}-src/Unix";
tools/networking/reaver-wps-t6x/default.nix:18:  sourceRoot = "reaver-wps-fork-t6x-v${version}-src/src";
```

> Note that I'm not sure if this is the proper way to deal with the issue

It's not. Some projects found a solution in [`setSourceRoot`](https://nixos.org/nixpkgs/manual/#ssec-unpack-phase):
```
applications/science/logic/ekrhyper/default.nix:22:  setSourceRoot = "export sourceRoot=$(echo */ekrh/src/)";
applications/science/misc/golly/beta.nix:28:    export sourceRoot="$(echo */gui-wx/configure)"
tools/misc/fontforge/fontforge-fonttools.nix:16:  setSourceRoot = ''export sourceRoot="$(echo */contrib/fonttools)"'';
```
