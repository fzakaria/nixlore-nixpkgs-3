From: "aboseley" <aboseley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flex: disable tests when cross compiling
Date: Wed, 23 Dec 2015 11:23:06 +0000
Message-ID: <11898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11898
X-GitHub-Login: aboseley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross compiling the test executable probably won't run on the build machine.  I've just removed the 'test' directory from the makefile.in which seems to do the trick.

Here's the testcase.
```
let
  pkgsNoParams = import <nixpkgs> {};

  system = builtins.currentSystem;

  rasberryPieCross = {
    config = "armv6l-unknown-linux-gnueabi";
    bigEndian = false;
    arch = "arm";
    float = "hard";
    fpu = "vfp";
    withTLS = true;
    libc = "glibc";
    platform = pkgsNoParams.platforms.raspberrypi;
    openssl.system = "linux-generic32";
    gcc = {
      arch = "armv6";
      fpu = "vfp";
      float = "softfp";
      jabi = "aapcs-linux";
    };
  };

  pkgs = import <nixpkgs> {
     inherit system;
     crossSystem = rasberryPieCross;
     config = { 
      allowUnfree = false;
    };
  };
in
  pkgs.flex.crossDrv
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11898
base-commit: 1c120c55fbf2f034b4d3bfff87af85bf7bb11812
