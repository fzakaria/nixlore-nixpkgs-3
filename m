From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Do not use appendToName in all-packages.nix
Date: Wed, 11 Sep 2019 19:05:44 +0000
Message-ID: <68519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68519
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noticed in https://github.com/repology/repology/issues/854#issuecomment-530450656, some packages use `appendToName` in `all-packages.nix` to distinguish variants by `nix-env`.

https://github.com/NixOS/nixpkgs/blob/848ea3af656663e634a79f1fdab866bc77dca895/pkgs/top-level/all-packages.nix#L2036

We should move that `name` modification to the package expression itself so that the package name is always the same when doing `.override { enableStandardFeatures = true; }`.

cc @volth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68519
