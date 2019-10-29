From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amazon-image.nix does not take in account for NVMe-only EC2
Date: Tue, 29 Oct 2019 22:21:54 +0000
Message-ID: <72274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72274
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If you have NVMe-only EC2, the GRUB installation will fail.

**To Reproduce**
Steps to reproduce the behavior:
1. Take an NVMe-only EC2 instance, a t3a.large for example.
2. Try to `nixops deploy` something to it.
3. GRUB install will fail.

**Expected behavior**
GRUB installation should succeed.

**Additional context**
`amazon-image.nix` hardcodes `/dev/xvda` as device, when it's possible it is only `/dev/nvme0n1`.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.7-arch1-1-ARCH, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixpkgs-20.03pre197736.91d5b3f07d2"`
 - channels(raito): `"nixpkgs-20.03pre197736.91d5b3f07d2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
module: amazon-image
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72274
