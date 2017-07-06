From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nixos/=E2=80=A6/swap.nix:_don't_create_a_LUKS_heade?= =?utf-8?q?r_for_randomEncryption?=
Date: Thu, 06 Jul 2017 20:31:49 +0000
Message-ID: <27188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27188
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating and then erasing the key relies on the disk erasing data
correctly, and otherwise allows attackers to simply decrypt swap just
using "secretkey". We don't actually need a LUKS header, so we can save
ourselves some pointless disk writes and identifiability.

In addition, I wouldn't have made the awful mistake of backing up my swap partition's LUKS header instead of my zpool's. May my data rest in peace.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27188
base-commit: 968e0b2bafd724e6cfeff1584bcf99d1d2941d66
