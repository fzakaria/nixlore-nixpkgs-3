From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] document nix-env bug relating to multiple output installation
Date: Wed, 01 Jan 2020 19:08:43 +0000
Message-ID: <76794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76794
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document the issue and workaround discussed in https://discourse.nixos.org/t/cant-find-a-way-to-install-gnumake-info-files-to-user-environment/3534 @doronbehar @lilyball @lheckemann

cc @dtzWill @matthewbauer as you both worked in that space in https://github.com/NixOS/nixpkgs/pull/35884

I encountered the issue trying to install netcat from nix-env, which is not easy anymore since it is provided via the `nc` output of libressl which is not part of `outputsToInstall` (https://github.com/NixOS/nixpkgs/pull/14708, https://github.com/NixOS/nixpkgs/pull/39634)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76794
base-commit: 1fbc28c5f6219068e8ff306b0b6a4245302e901b
