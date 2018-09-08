From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] mark long-failing packages broken for 18.09
Date: Sat, 08 Sep 2018 18:14:59 +0000
Message-ID: <46385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46385
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

While looking at Hydra failures for ZHF #45960, I found some packages that have been failing for a long time. Great opportunity to start a little clean-up for 18.09.

I propose a simple rule:
A package that has not had a successful Hydra build since 2018-03-01 (before 18.03 was branched off) deserves neither immediate investigation nor more Hydra resources, and will be marked broken right away. It would have been fixed by now if there was demand for it.

Of course, whoever is interested can fix and resurrect them later... If that doesn't happen, these packages should be removed for 19.03.

I'll keep adding more packages to this list as I find them, and merge when the list is long enough :smile:

###### How you can help

- Drop a comment if you find more packages that should be on this list
- Also tell me if I'm wrong and a package should NOT be marked broken
- Committers, feel free to add commits to this PR

---

cc @samueldr @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46385
base-commit: b58a230c60c31effd8eac43cb3a88d172ee19b71
