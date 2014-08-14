From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Unable to compile/link on darwin
Date: Thu, 14 Aug 2014 15:48:46 +0000
Message-ID: <3592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3592
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this additional path allows me to compile again on my system.

I'm running Mac OSX 10.8.5 (Mountain Lion) with Xcode 5.1.1. I've been using nix successfully for some time, and have some custom packages that `import <nixpkgs>`.  A few days ago, I did a `nix-channel --update`, and was then unable to compile anything. As far as I know, that was the only change (I'd not installed OS updates nor upgraded Xcode). The error I encountered was:
```
ld: file not found: /usr/lib/system/libsystem_asl.dylib for architecture x86_64
```
And in fact, there is no file in that location on my system.

I set NIX_DEBUG=1, and saw that it is compiling with the SDK for 10.9 (Mavericks)
```
extra flags to /nix/store/kbl68sdzwrp2c9dipm56diaq02cngjs8-native-darwin-cctools-wrapper/bin/ld:
  -L/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.9.sdk/usr/lib
```
At first I thought that was odd since I'm on 10.8. But, I checked with a co-worker also running 10.8, and that machine can still successfully compile, is also using 10.9 SDK within nix, and **does have `/usr/lib/system/libsystem_asl.dylib`**. So I'm not sure if my system is supposed to have it and it somehow got deleted (I can't imagine how), or what.

But, inside the SDK path, I _do_ have that file, and I was able to successfully compile again by adding `$SDKROOT/usr/lib/system` to the library search path. I'm not sure this is the correct solution. I'm not all that familiar with Mac development.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3592
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
