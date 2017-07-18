From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mailutils fails to build on master
Date: Tue, 18 Jul 2017 18:17:45 +0000
Message-ID: <27475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27475
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The package mailutils fails to build on master for some time now: https://hydra.nixos.org/build/56249845
I was able to reproduce the error on my machine. Git bisect lead me to commit d07f30f628f52186aa68b0c918c88aa9ed36f988 as first bad one but I do not know why it would cause the failure.

ping @ryantrinkle (author of suspected commit), @vrthra (maintainer of mailutils)

### Steps to reproduce
With current nixpkgs master:
```nix-build '<nixpkgs>' --option build-use-chroot true --option build-use-sandbox true --keep-going -A mailutils```
## Technical details
https://nix-cache.s3.amazonaws.com/log/sxc52lb5c1gd9idldqq0drz3nln65xap-mailutils-2.2.drv

* Nix version: 1.11.11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27475
