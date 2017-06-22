From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_3_16_14: fix OS X build by passing deployment version
Date: Thu, 22 Jun 2017 21:38:33 +0000
Message-ID: <26772.c310510094@nixpkgs.nixlore.dev>
In-Reply-To: <26772@nixpkgs.nixlore.dev>
References: <26772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26772#issuecomment-310510094
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that gyp fails if Xcode is not installed, even tho it has a perfectly working version of clang from nix available. So it doesn't work on hydra [`v8_3_16_14.x86_64-darwin`](http://hydra.nixos.org/job/nixpkgs/trunk/v8_3_16_14.x86_64-darwin) or when sandboxing is enabled.

```
unpacking sources
unpacking source archive /nix/store/r37hrwd18wq06phzqv2gknlmkdd6rgdz-v8-3.16.14.11.tar.bz2
source root is v8-3.16.14.11
setting SOURCE_DATE_EPOCH to timestamp 1364868733 of file v8-3.16.14.11/build/gyp/tools/pretty_vcproj.py
patching sources
configuring
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.

No receipt for 'com.apple.pkg.CLTools_Executables' found at '/'.

No receipt for 'com.apple.pkg.DeveloperToolsCLILeo' found at '/'.

No receipt for 'com.apple.pkg.DeveloperToolsCLI' found at '/'.

xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
```
