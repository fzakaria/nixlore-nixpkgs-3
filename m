From: "ChrisJefferson" <ChrisJefferson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MacOS_SDK needs updating from 10.10
Date: Thu, 26 May 2016 11:31:41 +0000
Message-ID: <15718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15718
X-GitHub-Login: ChrisJefferson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`os-specific/darwin/apple-sdk` hard-wires the SDK version to 10.9, but `os-specific/darwin/apple-source-releases` includes framework versions from 10.11 and 10.10, including `IOKitUser`.

The `IOKitUser` then won't work in 10.11, as it includes strings like `AVAILABLE_MAC_OS_X_VERSION_10_10_AND_LATER` which should be defined in apple-sdk, but aren't defined in 10.9's (obviously).

So basically, apple-sdk needs versioning in the same was as the frameworks.
### Steps to reproduce

I found this trying to make a working mplayer package, but anything which tries to `#include "/hid/IOHIDDevice.h"` from IOKit will hit this problem.
## Technical details
- System: Mac os X 10.11.5
- Nix version: 1.11.2
- Nixpkgs version: "16.09pre83147.df89584"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15718
