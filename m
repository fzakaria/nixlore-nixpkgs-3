From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: expected function body after function declarator AVAILABLE_MAC_OS_X_VERSION_10_10_AND_LATER in IOHIDDevice.h
Date: Wed, 09 Mar 2016 03:06:13 +0000
Message-ID: <13779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13779
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`)
  Darwin arda 15.3.0 Darwin Kernel Version 15.3.0: Thu Dec 10 18:40:58 PST 2015; root:xnu-3248.30.4~1/RELEASE_X86_64 x86_64
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.1
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  16.09pre78318.e82dcd7
## Describe your issue here

It looks like IOKit 10.10 needs a libSystem that is also 10.10 (currently libSystem and the rest of stdenv is still at 10.9). A quick fix could patch this line up but I'm thinking that more problems are going to come. Is there a reason we haven't update libSystem to 10.10/10.11? I've looked into and it looks like there a lot of patches that will have to be redone because enough stuff is thrown off.
```
In file included from /nix/store/dfvrzc0p99vp3gx2q7w79iiq14drj851-IOKit-osx-10.10.5/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDLib.h:31:
/nix/store/dfvrzc0p99vp3gx2q7w79iiq14drj851-IOKit-osx-10.10.5/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDevice.h:315:1: error: expected function body after function declarator
AVAILABLE_MAC_OS_X_VERSION_10_10_AND_LATER;
^
```
### Steps to reproduce
``` sh
git clone https://github.com/NixOS/nixpkgs.git
cd nixpkgs
git fetch https://github.com/matthewbauer/nixpkgs.git darwin-fixes
git checkout 76748c3aa6d9cf4c4911186e647505f50746f840
nix-build -A mplayer
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13779
