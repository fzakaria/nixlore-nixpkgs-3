From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellngPackages.ghcWithPackages is removed by `nix-env -u`
Date: Thu, 26 Feb 2015 18:21:01 +0000
Message-ID: <6575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6575
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I think this is due to a name clash. `haskellngPackages.ghcWithPackages` produces a derivation called `ghc-7.8.4`, but `nix-env -u` "upgrades" it to `ghc-7.8.4-wrapper`, which is not only missing the additional packages, but is from the original `haskellPackages` as far as I can tell.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6575
