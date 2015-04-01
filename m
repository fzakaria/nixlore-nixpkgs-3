From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a stdenv that doesn't depend on GCC
Date: Wed, 01 Apr 2015 11:54:36 +0000
Message-ID: <7118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7118
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And use this in trivial builders like `writeText`. This will prevent commands like `nixos-rebuild switch` from pulling in GCC when nothing actually needs to be compiled.

The only problem is what to do with `runCommand`, since there might be a few uses that actually invoke gcc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7118
