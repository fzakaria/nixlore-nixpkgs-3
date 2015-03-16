From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] owncloud: don't store plaintext adminPassword in nix store
Date: Mon, 16 Mar 2015 22:48:54 +0000
Message-ID: <6842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6842
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than using openssl to hash the password at build time, and hence
leaving the plaintext password world-readable in the nix store, we can
instead hash the password in the nix expression itself using
builtins.hashString.

I'm new to nix and nixpkgs so I would appreciate feedback on this PR.  In particular, I note that hashString isn't used anywhere else in nixpkgs so I wonder if this somehow is not idiomatic.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6842
base-commit: 51a8a43dfc3214d0f7db1f01ef95eaa26a266025
