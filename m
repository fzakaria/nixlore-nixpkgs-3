From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: 1.0.6 -> 1.6.6
Date: Mon, 09 May 2016 17:50:35 +0000
Message-ID: <15310.c217937356@nixpkgs.nixlore.dev>
In-Reply-To: <15310@nixpkgs.nixlore.dev>
References: <15310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15310#issuecomment-217937356
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this has the same "builder downloads from internet" issue as earlier arduino 1.0 -> 1.6 update PRs:

```
$ nix-build -A arduino
these derivations will be built:
  /nix/store/xjv1j3mww4jx1vccfc0p1inlcrlgx2if-arduino-1.6.6.drv
building path(s) ‘/nix/store/58sdiphd4pm3811gir0b8j718pgq8zvk-arduino-1.6.6’
...
untar-unzip-download:
      [get] Getting: http://downloads.arduino.cc/reference-1.6.6-3.zip
      [get] To: /tmp/nix-build-arduino-1.6.6.drv-0/Arduino-1.6.6-src/build/shared/reference-1.6.6-3.zip
      [get] Error getting http://downloads.arduino.cc/reference-1.6.6-3.zip to /tmp/nix-build-arduino-1.6.6.drv-0/Arduino-1.6.6-src/build/shared/reference-1.6.6-3.zip

untar-unzip-checksum:
     [echo] Testing checksum of "shared/reference-1.6.6-3.zip"
 [checksum] Could not find file /tmp/nix-build-arduino-1.6.6.drv-0/Arduino-1.6.6-src/build/shared/reference-1.6.6-3.zip to generate checksum for.

BUILD FAILED
```
