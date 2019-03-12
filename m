From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cachix uses haskell overlays in a confusing manner
Date: Tue, 12 Mar 2019 16:58:04 +0000
Message-ID: <57529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57529
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
See: https://github.com/NixOS/nixpkgs/commit/d45ba336b28661b16e6c8bb027bb68ba4e62c1c6#diff-f782e93e4ac11c4f85af5d7703334425R3

Ultimately caused by #26561

The way cachix uses the haskellPackages.override causes a lot of confusion if a user is actually using the (arguably broken) haskellPackages.extend. `nix-env -qa` etc. will misbehave due to the now-missing `override` attribute.

Even if the user _is_ using `override`, their overlays will get nuked in the cachix drv due to the fact that cachix' `overrides` isn't composing any existing overrides.

I believe in-tree derivations should use neither of these functions as-is due to the user experience, and instead settle for simple `callPackage` overrides that don't cause issues like this.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57529
