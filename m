From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/networkmanager: fix merging options
Date: Wed, 06 Nov 2019 17:56:58 +0000
Message-ID: <72916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72916
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incorrect merging of modules in https://github.com/NixOS/nixpkgs/pull/64364 resulted in dhcpcd being enabled causing flaky network connection.

Fixing it uncovered an infinite recursion from the same commit, previously masked by the incorrect merge.

We can just drop the `mkDefault` for `networking.wireless.enable` as it is already `false` by default.

Closes: https://github.com/NixOS/nixpkgs/issues/72416

cc @laikq, @alexeymuranov ([reporters](https://github.com/NixOS/nixpkgs/issues/72416)), @JohnAZoidberg ([cause of breakage](https://github.com/NixOS/nixpkgs/pull/64364)),  @worldofpeace ([backporter](https://github.com/NixOS/nixpkgs/commit/dcc4078492574089a92fef38db8cda527b375e0f))

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72916
base-commit: 2e52f98ddbe9ddd91f65f8df471d84e1e4077bdf
