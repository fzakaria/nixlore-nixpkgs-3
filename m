From: "marenz2569" <marenz2569@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/luksroot: GPG Smartcard support does not work with nixops
Date: Thu, 29 Aug 2019 14:03:56 +0000
Message-ID: <67690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67690
X-GitHub-Login: marenz2569
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
GPG Smartcard support does not work with nixops, as the keys are directly copied on build. There is not the use of a trivial builder.

**To Reproduce**
Steps to reproduce the behavior:
1. Specify boot.initrd.luks.devices."name".gpgCard to the paths of encryptedPass and publicKey.
2. Deploy with nixops

**Expected behavior**
A builder should copy the files in the nix store and then to initrd

Maintainer information:
```yaml
module: system/boot/luksroot
```
Fixed in PR #67582

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67690
