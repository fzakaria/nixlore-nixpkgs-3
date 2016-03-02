From: "trane" <trane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make scala versions explicit
Date: Wed, 02 Mar 2016 17:50:22 +0000
Message-ID: <13622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13622
X-GitHub-Login: trane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the non-determinism of a particular Scala package was an
issue since `scala` pointed to the most recent stable release (which can
change at any time). Likewise, Scala 2.9, 2.10 were also pointing to
some recent stable version of their respective semantic version.

This commit makes the versions explicit, easily gaining that determinism
(much like how the Haskell and Erlang packages are done). For backwards
compatibility the old package pointers of `scala`, `scala_2_9`, and
`scala_2_10` continue to work as they used to.

Fixes #13620

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13622
base-commit: ba0582670796acdeeb9ab0001a7edd0b08290d4f
