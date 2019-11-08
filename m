From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coqPackages.InteractionTrees: init at 1.0.0
Date: Fri, 08 Nov 2019 21:04:38 +0000
Message-ID: <73075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73075
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package required a bit of refactoring, I would love for someone to double-check and comment on that.

`InteractionTrees` has only one release, version 1.0.0. It dates from a while back, so I wanted to package both it, and a more recent version pointing at the current master branch.

Sadly, those have pretty different requirements on `paco` and `coq-ext-lib`. In particular, while I recently made `coq-ext-lib` be at version 0.10.3 for recent Coq versions, they supposedly have made a breaking change as far as InteractionTrees is concerned between 0.10.2 and 0.10.3.

So `InteractionTrees_20191104` wants `coq-ext-lib=0.10.2`, which meant I had to make that available. In order to get that flexibility, I have parameterized `InteractionTrees` over builders for `paco` and `coq-ext-lib` (see in `coq-packages.nix`). I'm not sure that this is the way to go, so feedback on this would be appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73075
base-commit: 54b04766188387f055e1582ddc6e62d13226d98e
