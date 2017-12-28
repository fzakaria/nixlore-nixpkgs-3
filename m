From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc: wire up new binary ghc for bootstrapping
Date: Thu, 28 Dec 2017 10:04:37 +0000
Message-ID: <33129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33129
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change brings development feedback loop improvement
from a couple of ghc rebuilds to only one for working on generic
builder.

To completely eliminate the rebuilds, use two nixpkgs clones
and point boot packages to the unmodified one.

Fixes https://github.com/NixOS/nixpkgs/issues/19926

Tested only on linux, I've found no regressions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33129
base-commit: f297764c5a29fb8b953f166cb826be6e425330f7
