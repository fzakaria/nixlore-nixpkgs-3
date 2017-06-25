From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: overrideScope loses previously applied overrides
Date: Sun, 25 Jun 2017 19:23:22 +0000
Message-ID: <26852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26852
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskellPackages.git-annex.src` in 9721c545927610b77a304011d4aee72e098352cb is not what you'd expect. The previously applied `overrideCabal` is lost after `overrideScope`. This works correctly only if `overrideScope` is applied first.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26852
