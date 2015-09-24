From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update arduino package from 1.0.6 to 1.6.5-r3
Date: Thu, 24 Sep 2015 20:54:25 +0000
Message-ID: <10047.c143048407@nixpkgs.nixlore.dev>
In-Reply-To: <10047@nixpkgs.nixlore.dev>
References: <10047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10047#issuecomment-143048407
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting build failure:

```
$ nix-build -A arduino
...
untar-unzip-download:
      [get] Getting: http://downloads.arduino.cc/reference-1.6.0.zip
      [get] To: /tmp/nix-build-arduino-1.6.5-r3.drv-0/Arduino-1.6.5-r3-src/build/shared/reference-1.6.0.zip
      [get] Error getting http://downloads.arduino.cc/reference-1.6.0.zip to /tmp/nix-build-arduino-1.6.5-r3.drv-0/Arduino-1.6.5-r3-src/build/shared/reference-1.6.0.zip

untar-unzip-checksum:
     [echo] Testing checksum of "shared/reference-1.6.0.zip"
 [checksum] Could not find file /tmp/nix-build-arduino-1.6.5-r3.drv-0/Arduino-1.6.5-r3-src/build/shared/reference-1.6.0.zip to generate checksum for.

BUILD FAILED
/tmp/nix-build-arduino-1.6.5-r3.drv-0/Arduino-1.6.5-r3-src/build/build.xml:83: The following error occurred while executing this line:
/tmp/nix-build-arduino-1.6.5-r3.drv-0/Arduino-1.6.5-r3-src/build/build.xml:637: The following error occurred while executing this line:
/tmp/nix-build-arduino-1.6.5-r3.drv-0/Arduino-1.6.5-r3-src/build/build.xml:149: The following error occurred while executing this line:
/tmp/nix-build-arduino-1.6.5-r3.drv-0/Arduino-1.6.5-r3-src/build/build.xml:726: Could not find file /tmp/nix-build-arduino-1.6.5-r3.drv-0/Arduino-1.6.5-r3-src/build/shared/reference-1.6.0.zip to generate checksum for.
```

It's the same issue as in https://github.com/NixOS/nixpkgs/pull/6694.
