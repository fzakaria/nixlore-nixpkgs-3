From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add openjdk8
Date: Sun, 18 Jan 2015 21:17:51 +0000
Message-ID: <5833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5833
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all this is my first attempt at nix packaging so there are probably a lot of thing to improve :)
I tried staying somewhat close to the way openjdk7 is built in nix. For this reason I also tried leaving the patches in (after all they are probably useful for something :)). However two of them can't be applied at all as the files they are referring to don't exist anymore, so I removed them. The configure and buildphase look quite different. I sticked very close to the official build guide there. The symlinks in the prePatch phase are so that I can reuse some of the patches from openjdk7.
It might be a good idea to unify the derivations for openjdk7 and openjdk8 a bit more but currently this is over my head :)
Any feedback is appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5833
base-commit: 02e7a4d403798f3bdfe92283066f227732f886c8
