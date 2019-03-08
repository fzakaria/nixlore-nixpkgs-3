From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs_{6,8,10,11}_x: update, security fixes
Date: Fri, 08 Mar 2019 14:42:52 +0000
Message-ID: <57074.c470951432@nixpkgs.nixlore.dev>
In-Reply-To: <57074@nixpkgs.nixlore.dev>
References: <57074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57074#issuecomment-470951432
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good so far. `maxima` fails to build:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/b5vw1xsm1m61872lfc1l3v258rfq92jh-maxima-5.42.2.tar.gz
source root is maxima-5.42.2
setting SOURCE_DATE_EPOCH to timestamp 1548179401 of file maxima-5.42.2/interfaces/xmaxima/doc/xmaxima_toc.html
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/2pwmmwn3v4nw3r2apmzlvbl2bfy8pan7-infodir.patch?id=07d6c37d18811e2b377a9689790a7c5e24da16ba
patching file src/init-cl.lisp
applying patch /nix/store/3gsp39bvn1mn0jid96ayfhw1hxfq09qq-matrixexp.patch?id=07d6c37d18811e2b377a9689790a7c5e24da16ba
patching file share/linearalgebra/matrixexp.lisp
applying patch /nix/store/0xfa805ac0xpgfn8rk2l6faw66ywpiff-undoing_true_false_printing_patch.patch?id=07d6c37d18811e2b377a9689790a7c5e24da16ba
patching file src/grind.lisp
applying patch /nix/store/fk5sgpnc8fg55zah4d39dnkhhdhmm8s0-0001-taylor2-Avoid-blowing-the-stack-when-diff-expand-isn.patch?id=07d6c37d18811e2b377a9689790a7c5e24da16ba
patching file src/hayat.lisp
Hunk #1 succeeded at 2190 (offset 1 line).
Hunk #2 succeeded at 2250 (offset 1 line).
Hunk #3 succeeded at 3009 (offset 1 line).
applying patch /nix/store/80yz16jiyq1mb85a62k8rndlsm1cw2cb-maxima.system.patch?id=07d6c37d18811e2b377a9689790a7c5e24da16ba
patching file src/maxima.system
applying patch /nix/store/6mgci163mj7nwzspwmvmvxc4lcnrmwvj-known-ecl-failures.patch
patching file tests/testsuite.lisp
Hunk #1 FAILED at 25.
1 out of 1 hunk FAILED -- saving rejects to file tests/testsuite.lisp.rej
```

Still rebuilding all of the other packages.
