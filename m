From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] edk2, OVMF: Fix build on GCC 4.9
Date: Mon, 20 Jul 2015 06:08:16 +0000
Message-ID: <8896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8896
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The toolchain must be correctly specified in the OVMF build or it fails
with 'Unsupported section alignment':

http://hydra.nixos.org/build/23859056

Tested with `tests.bootUefiUsb.x86_64-linux` and `tests.bootUefiCdrom.x86_64-linux`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8896
base-commit: 6eab1065f124701a85f2f747589db24ee004c68b
