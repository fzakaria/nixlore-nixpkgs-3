From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Patch npm packages to ignore npm requirements
Date: Sat, 07 Feb 2015 14:18:12 +0000
Message-ID: <6215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6215
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some npm packages strictly require a specific npm version because npm don't handle some version requirements the same way in 1.0 and 2.0.

However, Nix don't use npm for dependency resolution (this is always achieved with npm 1.0 criteria by npm2nix), so these requirements turns out to be pointless and just crashes some package installations.

This patch removes npm requirements so the packages can still be built.

This solves #5787.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6215
base-commit: 73c43b4e4f9d47e4a47fef6b210fb97a1ad8cc75
