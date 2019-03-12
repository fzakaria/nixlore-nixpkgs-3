From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine does not build on darwin
Date: Tue, 12 Mar 2019 13:21:51 +0000
Message-ID: <36932.c471997670@nixpkgs.nixlore.dev>
In-Reply-To: <36932@nixpkgs.nixlore.dev>
References: <36932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36932#issuecomment-471997670
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like I'm running into this:

```
Checking for libxml2 and libxslt... yes
Checking for compatible system libxml2... no
Checking for minizip... no
Checking for system ninja... yes
Checking for opus... yes
Checking for protobuf... no
Checking for re2... no
Checking for snappy... no
Checking for xcomposite... no
Checking for xcursor... no
Checking for xi... no
Checking for xrandr... no
Checking for xtst... no
Checking for zlib... yes
Done running configuration tests.

Configure summary:

Qt WebEngine:
  Embedded build ......................... no
  Pepper Plugins ......................... yes
  Printing and PDF ....................... yes
  Proprietary Codecs ..................... yes
  Spellchecker ........................... yes
  Native Spellchecker .................... no
  WebRTC ................................. yes
  Use System Ninja ....................... yes
  Geolocation ............................ yes
  Use v8 snapshot ........................ yes
  Use ALSA ............................... no
  Use PulseAudio ......................... no
  Optional system libraries used:
    re2 .................................. no
    icu .................................. no
    libwebp, libwebpmux and libwebpdemux . yes
    opus ................................. yes
    ffmpeg ............................... no
    libvpx ............................... yes
    snappy ............................... no
    libsrtp .............................. no
    glib ................................. no
    zlib ................................. yes
    minizip .............................. no
    libevent ............................. yes
    jsoncpp .............................. no
    protobuf ............................. no
    libxml2 and libxslt .................. no
    lcms2 ................................ no
    png .................................. no
    JPEG ................................. yes
    harfbuzz ............................. yes
    freetype ............................. no

Qt is now configured for building. Just run 'make'.
Once everything is built, Qt is installed.
You should NOT run 'make install'.
Note that this build cannot be deployed to other machines or devices.

Prior to reconfiguration, make sure you remove any leftovers from
the previous build.

Project ERROR:
Using Xcode version , but at least version 7.3 is required to build Qt WebEngine.

builder for '/nix/store/rs9z50r8k67b7hk2hmkrm7mqmmqyrfc0-qtwebengine-5.11.3.drv' failed with exit code 3
cannot build derivation '/nix/store/7wwrbw00c93vmrq727cbsl9pb1m2k5qg-python3.7-PyQt-5.11.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sv8llx3yzmn916j9h4nkvfih9xs5n5l2-anki-2.1.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/05imsd87s931bv8dw3y75y67fq73fvvf-miscTools.drv': 1 dependencies couldn't be built
error: build of '/nix/store/05imsd87s931bv8dw3y75y67fq73fvvf-miscTools.drv' failed
```

My CLT version is higher than 7.3 though:

```
macOS: 10.13.6-x86_64
CLT: 10.1.0.0.1.1539992718
Xcode: 10.1
```
