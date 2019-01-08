From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsForQt5.qgpgme fails tests (breaking kde/plasma)
Date: Tue, 08 Jan 2019 08:12:24 +0000
Message-ID: <53632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53632
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[qgpgme failure on hydra](https://hydra.nixos.org/build/86830084) (this is a qt specific test):
> FAIL!  : TofuInfoTest::testTofuConflict() 'sig.validity() == Signature::Marginal' returned FALSE. ()
   Loc: [t-tofuinfo.cpp(458)]
PASS   : TofuInfoTest::cleanupTestCase()
Totals: 7 passed, 1 failed, 0 skipped, 0 blacklisted, 1047ms

[kde breakage](https://hydra.nixos.org/eval/1499088?filter=kde&compare=1498930&full=)

This seems to affect master too, but for some reason it's been built successfully once.

The aarch64 build started failing when updating qt5 from 5.11 to 5.12 making it the likely root cause: https://hydra.nixos.org/build/86769014

Edit: the cause was expired testing keys: https://dev.gnupg.org/T3815#121469

cc `gpgpme` maintainer @primeos 
cc @bkchr as you've been active in keeping plasma/kde up to date lately.

ping staging next: #53483

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53632
