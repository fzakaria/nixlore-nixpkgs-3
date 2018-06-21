From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix Android-prebuilt ghc build
Date: Thu, 21 Jun 2018 00:13:57 +0000
Message-ID: <42312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42312
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This should address some of the issues with GHC on prebuilt Android.

Note: even with the GMP fix, GHC will still not use it for cross compilation because the default for all cross GHC will be integer-simple (https://github.com/ghc/ghc/blob/master/mk/flavours/perf-cross.mk#L13) & it is never overriden in the GHC derivtion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42312
base-commit: b0b76bf75a7661221ee80e90af6c5bd7fe086101
