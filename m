From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ice-bar: disable automatic update checks by default
Date: Tue, 29 Dec 2026 14:34:41 +0000
Message-ID: <608196.r6546392814@nixpkgs.nixlore.dev>
In-Reply-To: <608196@nixpkgs.nixlore.dev>
References: <608196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608196#pullrequestreview-6546392814
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229143441.0ugotHn0ZoN5I9B_4fyHdzNutmMjDgp_QDMGzqaDWjs@z>

I built the package on `aarch64-darwin`. It opens correctly.

The original app has the hardened runtime flag (runtime), but the re-signed one doesn't. Could you add --code-signature-flags runtime to the rcodesign call?

```
$ nix run nixpkgs#nixpkgs-review -- pr 608196
1 package built:
ice-bar

$ defaults read "$APP/Contents/Info.plist" SUEnableAutomaticChecks
0
# master
$ codesign -dv "$APP" 2>&1 | grep flags
CodeDirectory v=20500 size=16383 flags=0x10000(runtime) hashes=501+7 location=embedded

# this PR
$ codesign -dv "$APP" 2>&1 | grep flags
CodeDirectory v=20500 size=16372 flags=0x302(adhoc,hard,kill) hashes=501+7 location=embedded
```
