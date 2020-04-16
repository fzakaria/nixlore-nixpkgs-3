From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?qemu_fails_building_EC2_AMI:_`CPU_model_=E2=80=98host=E2=80=99_?= =?utf-8?q?requires_KVM`?=
Date: Thu, 16 Apr 2020 19:14:16 +0000
Message-ID: <85394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85394
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to generate an EC2 AMI, `qemu` fails with:

> qemu-system-x86_64: CPU model ‘host’ requires KVM

This has been reported by someone else in the NixOS Discourse too: https://discourse.nixos.org/t/new-constraint-between-release-19-09-and-20-03-in-package-qemu/6297

I've tried reverting https://github.com/NixOS/nixpkgs/commit/2bd296a7e9551fcc74330460d6bf47810a8f9555 and it succeeds for me, noting that's the commit that introduced the problem.

**To Reproduce**
Steps to reproduce the behavior:
1. Launch an EC2 instance
2. Run the following:
```shell
$ export NIXOS=/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/
$ nix-build -A amazonImage.x86_64-linux $NIXOS/release.nix
```

**Expected behavior**
Qemu would succeed in creating a disk image

**Notify maintainers**
cc @volth who's the author of the referenced commit. I'm not sure what the right fix is here, so would appreciate some guidance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85394
