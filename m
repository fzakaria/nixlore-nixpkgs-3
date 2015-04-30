From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grub2: Fix EFI-only installation
Date: Thu, 30 Apr 2015 09:36:39 +0000
Message-ID: <7643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7643
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed invalid check for `boot.loader.grub.devices`; grub-efi installation process only touches `boot.loader.efi.{cantouchEfiVariables,efiSysMountPoint}`. 

Prior to this change it was actually impossible to have an EFI-only grub2 installation -- the code path in install-grub.pl could never be reached. With this, you can (or at least I can on my test hardware).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7643
base-commit: 4cdb4a4fef93b54dd41aab93d333c703df4d5803
