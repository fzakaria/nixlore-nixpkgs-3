From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cross stdenv: let build package's build deps resolve to native packages
Date: Thu, 02 Feb 2017 21:39:54 +0000
Message-ID: <22387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22387
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This fixes the "sliding window" principle:

| phase | build platform | host platform | target platform  |
| ---  | ---- | ---- | ---- |
|  0. Run packages: | native |  foreign | foreign |
|  1. Build packages: | native | native | foreign |
|  2. Vanilla packages: | native | native | native |
|  3. Vanilla packages: | native | native | native |
|  n+3.  | ... | ... | ... |

Each stage's build dependencies are resolved against the previous stage,
and the "foreigns" are shifted accordingly. Vanilla packages alone are
built against themsevles, since there are no more "foreign"s to shift away.

Before, build packages' build dependencies were resolved against
themselves:

| phase | build platform | host platform | target platform  |
| ---  | ---- | ---- | ---- |
| 0. Run packages:     |  native | foreign |foreign |
| 1. Build packages:   |  native | native | foreign |
| 2. Build packages:  |   native | native | foreign |
| n+2.  | ... | ... | ... |

This is wrong because that principle is violated by the target
platform staying foreign.

This will change the hashes of many build packages and run packages, but
that is OK. This is an unavoidable cost of fixing cross compiling.

The cross compilation docs have been updated to reflect this fix.


###### Things done

This changes *all* the cross hashes, but no regressions in our limited tests. See http://hydra.nixos.org/jobset/nixpkgs/sonarpulse-cross-3-platforms/evals and specifically http://hydra.nixos.org/eval/1328058?compare=cross-trunk .

CC @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22387
base-commit: 09b6d2eaedf84b6810b33d24e89562a4d26caa7b
