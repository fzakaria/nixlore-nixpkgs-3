From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: update to 1.6.0
Date: Sat, 07 Mar 2015 13:34:57 +0000
Message-ID: <6694.c77689496@nixpkgs.nixlore.dev>
In-Reply-To: <6694@nixpkgs.nixlore.dev>
References: <6694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6694#issuecomment-77689496
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dajero: Thanks for making an easy to review PR, with a thorough commit message! Much appreciated.

Problem: The file arduino is trying to download at build time needs to be downloaded by nix. Letting the upstream build system download files is not allowed (for good reasons), and breaks when building with chroot.

```
$ git checkout origin/pr/6694
$ nix-build -A arduino
...
untar-unzip-download:
      [get] Getting: http://arduino.cc/download.php?f=/reference-1.6.0.zip
      [get] To: /tmp/nix-build-arduino.drv-0/Arduino-1.6.0-src/build/shared/reference-1.6.0.zip
      [get] Error getting http://arduino.cc/download.php?f=/reference-1.6.0.zip to /tmp/nix-build-arduino.drv-0/Arduino-1.6.0-src/build/shared/reference-1.6.0.zip

untar-unzip-checksum:
     [echo] Testing checksum of "shared/reference-1.6.0.zip"
 [checksum] Could not find file /tmp/nix-build-arduino.drv-0/Arduino-1.6.0-src/build/shared/reference-1.6.0.zip to generate checksum for.

BUILD FAILED
/tmp/nix-build-arduino.drv-0/Arduino-1.6.0-src/build/build.xml:68: The following error occurred while executing this line:
/tmp/nix-build-arduino.drv-0/Arduino-1.6.0-src/build/build.xml:576: The following error occurred while executing this line:
/tmp/nix-build-arduino.drv-0/Arduino-1.6.0-src/build/build.xml:146: The following error occurred while executing this line:
/tmp/nix-build-arduino.drv-0/Arduino-1.6.0-src/build/build.xml:664: Could not find file /tmp/nix-build-arduino.drv-0/Arduino-1.6.0-src/build/shared/reference-1.6.0.zip to generate checksum for.

Total time: 4 seconds
builder for ‘/nix/store/vz1d7d6pqv51njp5w29hf3733cz6lzfr-arduino.drv’ failed with exit code 1
error: build of ‘/nix/store/vz1d7d6pqv51njp5w29hf3733cz6lzfr-arduino.drv’ failed
```
