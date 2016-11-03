From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.stack: enableSharedExecutables = false;
Date: Thu, 03 Nov 2016 19:36:54 +0000
Message-ID: <20133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20133
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `stack` binary has a large number of dependencies, and therefore
loads a large number of shared objects on startup (I count 20,000 `open`
syscalls with `strace` when running `stack --version`).

Statically linking haskell dependencies brings the time taken for `stack
--version` from 1.3 seconds to 0.006 seconds on my machine. I think it's
worth it, since the binary is frequently invoked for short operations
during a dev workflow.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20133
base-commit: 6c2324311e109efbc538e48ff5148b4c1c250bc3
