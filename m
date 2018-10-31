From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] setup.sh: avoid running the same hook twice
Date: Wed, 31 Oct 2018 20:13:08 +0000
Message-ID: <49552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49552
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In strictDeps=false, we don’t want the same package hook to be run
twice, otherwise we get duplicates in some flags.

Fixes #41340

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49552
base-commit: 8657f25239fe62abce06347f110d043e2d303968
