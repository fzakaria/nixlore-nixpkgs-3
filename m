From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SageMath is broken and outdated
Date: Wed, 12 Jul 2017 17:58:21 +0000
Message-ID: <27335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27335
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Since Sage is huge and complicated, I figured I would make this issue to collaboratively track progress and share branches. One big issue is that Sage 7 [no longer supports `make install`](https://github.com/sagemath/sage/blob/ffb59227f6b80c4d938b34d2e3493eeb429323d1/Makefile#L132), instead they use some [custom build system](https://github.com/sagemath/binary-pkg) with scant documentation 😞.

[This branch](https://github.com/siddharthist/nixpkgs/blob/e010e12273b0e0a578346c71bc125b1ce2fe035c/pkgs/applications/science/math/sage/default.nix) has the correct SHA256 for Sage 7.6 and updates a patch file. It currently fails when Sage tries to build `xz`.

Some nice things to do for the future:
 - [ ] Use ATLAS from nixpkgs (see [variable `SAGE_ATLAS_LIB`](http://doc.sagemath.org/html/en/installation/source.html#environment-variables))
 - [ ] Create NixOS service for running a [Sage notebook server](https://github.com/sagemathinc/cocalc)

cc: @volhovM @listx @cmfwyp @FlorentBecker

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27335
