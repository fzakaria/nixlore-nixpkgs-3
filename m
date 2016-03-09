From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fatal error: 'CoreFoundation/CFAttributedString.h' file not found
Date: Wed, 09 Mar 2016 02:54:28 +0000
Message-ID: <13778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13778
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

I was hoping to fix this myself but I haven't come up with anything.

To make sure that we are on the same page:
- Kernel: (run `uname -a`)
  Darwin arda 15.3.0 Darwin Kernel Version 15.3.0: Thu Dec 10 18:40:58 PST 2015; root:xnu-3248.30.4~1/RELEASE_X86_64 x86_64
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.1
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  16.09pre78318.e82dcd7
## Describe your issue here

I think it's related to different versions of the OS X app sources from 10.9 and 10.10 but I'm not 100 on that. I can't figure much out on why it can't find CoreFoundation/CFAttributedString.h which looks like it should be available in 10.9.
### Expected result

No error
### Actual result

This error:
```
In file included from /nix/store/r6mrjh88ycf1b4r4r5bfrb37dr9hz5yl-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/AppKit.h:10:
In file included from /nix/store/sap31sxm00cm32xpvb30qbwfgqy3shjc-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:141:
In file included from /nix/store/sap31sxm00cm32xpvb30qbwfgqy3shjc-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:7:
In file included from /nix/store/12fscpjw56h6wljpfmkqaxzi3lgx4ylk-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:39:
In file included from /nix/store/fy2xdj37m96kgv2mg6wlf0ycs98b50qq-apple-framework-CoreText/Library/Frameworks/CoreText.framework/Headers/CoreText.h:27:
In file included from /nix/store/fy2xdj37m96kgv2mg6wlf0ycs98b50qq-apple-framework-CoreText/Library/Frameworks/CoreText.framework/Headers/CTFramesetter.h:22:
In file included from /nix/store/fy2xdj37m96kgv2mg6wlf0ycs98b50qq-apple-framework-CoreText/Library/Frameworks/CoreText.framework/Headers/CTTypesetter.h:21:
/nix/store/fy2xdj37m96kgv2mg6wlf0ycs98b50qq-apple-framework-CoreText/Library/Frameworks/CoreText.framework/Headers/CTLine.h:22:10: fatal error: 'CoreFoundation/CFAttributedString.h' file not found
#include <CoreFoundation/CFAttributedString.h>
         ^
1 error generated.
```
### Steps to reproduce
``` sh
git clone https://github.com/NixOS/nixpkgs.git
cd nixpkgs
git fetch https://github.com/matthewbauer/nixpkgs.git darwin-fixes
git checkout 76748c3aa6d9cf4c4911186e647505f50746f840
nix-build -A allegro
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13778
