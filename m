From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5.qtwebengine is broken on macOS
Date: Mon, 30 Dec 2019 19:16:19 +0000
Message-ID: <76715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76715
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full log:

https://gist.github.com/dhess/eccf0b973e7f632935a16b14c606fe45

Error message:

```
Done running configuration tests.

Configure summary:

Qt WebEngine:
  Embedded build ......................... no
  Full debug information ................. no
  Pepper Plugins ......................... yes
  Printing and PDF ....................... yes
  Proprietary Codecs ..................... yes
  Spellchecker ........................... yes
  Native Spellchecker .................... no
  WebRTC ................................. yes
  Use System Ninja ....................... yes
  Geolocation ............................ yes
  WebChannel support ..................... yes
  Use v8 snapshot ........................ yes
  Kerberos Authentication ................ no
  Support qpa-xcb ........................ no
  Use ALSA ............................... no
  Use PulseAudio ......................... no
  Clang version .......................... clang version 7.1.0 (tags/RELEASE_710/final)
  macOS minimum deployment target ........ 10.12
  Optional system libraries used:
    re2 .................................. no
    icu .................................. no
    libwebp, libwebpmux and libwebpdemux . yes
    opus ................................. yes
    ffmpeg ............................... no
    libvpx ............................... no
    snappy ............................... no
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
Once everything is built, you must run 'make install'.
Qt will be installed into '/nix/store/8vrf5yxh1lbfcnnjiqxyigl91m46p9fg-qtbase-5.12.6'.

Prior to reconfiguration, make sure you remove any leftovers from
the previous build.

Project ERROR:
Could not resolve SDK product version for 'macosx'.

builder for '/nix/store/9d41zz8sscxpx16k34q6nw3fynwmmqnl-qtwebengine-5.12.6.drv' failed with exit code 3
```

That's the result I get from my macOS remote builder. 

When I run the build on my desktop Mac, it builds fine and uses the impure SDK from my Catalina install (10.15.1):

```
Done running configuration tests.

Configure summary:

Qt WebEngine:
  Embedded build ......................... no
  Full debug information ................. no
  Pepper Plugins ......................... yes
  Printing and PDF ....................... yes
  Proprietary Codecs ..................... yes
  Spellchecker ........................... yes
  Native Spellchecker .................... no
  WebRTC ................................. yes
  Use System Ninja ....................... yes
  Geolocation ............................ yes
  WebChannel support ..................... yes
  Use v8 snapshot ........................ yes
  Kerberos Authentication ................ no
  Support qpa-xcb ........................ no
  Use ALSA ............................... no
  Use PulseAudio ......................... no
  Clang version .......................... clang version 7.1.0 (tags/RELEASE_710/final)
  macOS SDK version ...................... 10.15.1
  macOS minimum deployment target ........ 10.12
  Optional system libraries used:
    re2 .................................. no
    icu .................................. no
    libwebp, libwebpmux and libwebpdemux . yes
    opus ................................. yes
    ffmpeg ............................... no
    libvpx ............................... no
    snappy ............................... no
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
Once everything is built, you must run 'make install'.
Qt will be installed into '/nix/store/8vrf5yxh1lbfcnnjiqxyigl91m46p9fg-qtbase-5.12.6'.

Prior to reconfiguration, make sure you remove any leftovers from
the previous build.
```

However, the local build displays this warning repeatedly:

```
/nix/store/np30qrnfzyxvqablwl6nj42m7f41bpdw-qtbase-5.12.6-dev/mkspecs/features/mac/default_post.prf:5: 'xcodeSDKInfo' is not a recognized replace function.
```

I assume this is related to the `qtbase` macOS patches and hopefully gives some clue as to why it's broken.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76715
