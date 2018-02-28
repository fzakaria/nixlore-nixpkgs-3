From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to handle optional dependencies not available on the given (host) platform?
Date: Wed, 28 Feb 2018 01:09:14 +0000
Message-ID: <35906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35906
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example: `strace` optionally depends on `libunwind`, which hasn't yet been ported to `RISC-V`. Do we want the `strace` build expression to explicitly say `optional libunwind.supportsTarget libunwind`, or do we want the `libunwind` expression to simply be `null` on unsupported systems? Or is there another alternative?

@Ericson2314 @bgamari @dtzWill (we need @nixpkgs-cross...)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35906
