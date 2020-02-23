From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sun, 23 Feb 2020 22:09:18 +0000
Message-ID: <80075.c590122170@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-590122170
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using buildUserEnv to create a dev envrionment is getting out of my comfort zone. However, the headers for libX11 are contained in the "dev" output.

```
[14:08:41] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -A xorg.libX11.dev
/nix/store/q3lrcl2fjcnflv2bxi3v8nwsbpljr2l8-libX11-1.6.8-dev
[14:08:59] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ tree ./result-dev
./result-dev
├── include
│   └── X11
│       ├── cursorfont.h
│       ├── ImUtil.h
│       ├── Xcms.h
│       ├── XKBlib.h
│       ├── XlibConf.h
│       ├── Xlib.h
│       ├── Xlibint.h
│       ├── Xlib-xcb.h
│       ├── Xlocale.h
│       ├── Xregion.h
│       ├── Xresource.h
│       └── Xutil.h
├── lib
│   └── pkgconfig
│       ├── x11.pc
│       └── x11-xcb.pc
└── nix-support
    └── propagated-build-inputs
```
