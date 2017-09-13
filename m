From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting -u in stdenv to catch invalid variables
Date: Wed, 13 Sep 2017 02:52:14 +0000
Message-ID: <29296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29296
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I propose we do ```set -u```  in ```stdenv``` to ensure that we catch references to unset variables and blow up accordingly.

One example is this fix: https://github.com/NixOS/nixpkgs/commit/3f5611422309593a2cb609ac13a690134408c56f

Previously the derivation referenced ```$pname``` which should have been ```${pname}```. In this case, the impact was rather limited admittedly, but there is in all likelihood a number of bugs lurking because files end up in the wrong directory.

Changing this will probably cause a lot of breakage (assuming this is a widespread issue).

Cc: @Ericson2314 @Profpatsch @NeQuissimus @vcunat @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29296
