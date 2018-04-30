From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] setup: get enableParallelBuilding compatible with bmake
Date: Mon, 30 Apr 2018 01:33:59 +0000
Message-ID: <39699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39699
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The BSD version of make requires a space after "-j". In addition BSD make does not recognize the "--load-avg" option. From what I can tell this should be okay because load average already should default to the value set by "-j". Need more research on whether this is correct.

This is more of a proof of concept. Right now we can just set these args manually with BSD make.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39699
base-commit: f148c5c4a1ffa353836bfd18a94d457acf83bd36
