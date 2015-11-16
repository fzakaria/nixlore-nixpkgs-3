From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] platforms.nix: Use bcm2835_defconfig for RPi kernelHeadersBaseConfig
Date: Mon, 16 Nov 2015 11:42:54 +0000
Message-ID: <11047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11047
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kirkwood_defconfig was removed in the 3.17 kernel release, so
kernelHeadersBaseConfig needs to be changed in order to build
any Raspberry Pi stuff against linuxHeaders_3_18 (which has been the
default since the systemd 227 merge).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11047
base-commit: 76e93b6362140e3aec81ab1667b7ae9fb2be3588
