From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos containers: disable NixOS manual in container config.
Date: Sat, 14 Dec 2019 18:17:45 +0000
Message-ID: <75659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75659
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes ~2.5x speed up of an empty container instantiate, hence reduces
rebuild time of system with many declarative containers.

Note that this doesn't affect production systems much, because those most
likely already include `minimal.nix` profile.

Based on https://github.com/NixOS/nixpkgs/pull/75031#issuecomment-565206179

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75659
base-commit: 856d0a44ec2bb097bd9db6c9363880cf03e06b97
