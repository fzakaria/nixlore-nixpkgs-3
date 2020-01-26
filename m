From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.bustle: fix building on Hydra
Date: Sun, 26 Jan 2020 15:37:45 +0000
Message-ID: <78559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78559
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reasons, perhaps inherited from hgettext, bustle had
`hydraPlatforms = stdenv.lib.platforms.none` set in `hackage-packages.nix`.

It builds fine with our overrides so let's unset the attribute.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78559
base-commit: 970920a8f6e260d7544b1d931f0a90ced62423da
