From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] New darwin stdenv
Date: Tue, 03 Feb 2015 23:04:27 +0000
Message-ID: <6131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6131
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR ports the new darwin stdenv from joelteon/master. I've tried to structure it to not affect linux at all. The main features are:
- adding llvm-3.5 (though not as the default yet, we'll send a separate PR for that)
- adding the new darwin stdenv and a few darwin-specific packages
- removing old references to the extinct gccApple.

There are a number of packages that will still need some darwin-specific patches and logic, but these should all separate, minor PRs from now own.

/cc @shlevy @jwiegley @copumpkin @joelteon

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6131
base-commit: f8dacd8528a9631204cd0c1867c95a2d885fc9bc
