From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidiaLegacy390 fails to build
Date: Sun, 04 Aug 2019 12:46:53 +0000
Message-ID: <65937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65937
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

when upgrading my system the process fails at building the nvidiaLegacy390 driver with the following output:

```
patching file kernel/common/inc/nv-list-helpers.h
Hunk #2 FAILED at 93.
1 out of 2 hunks FAILED -- saving rejects to file kernel/common/inc/nv-list-helpers.h.rej
patching file kernel/nvidia-drm/nvidia-drm-connector.c
Hunk #1 FAILED at 30.
1 out of 1 hunk FAILED -- saving rejects to file kernel/nvidia-drm/nvidia-drm-connector.c.rej
patching file kernel/nvidia-drm/nvidia-drm-drv.c
Hunk #1 FAILED at 41.
1 out of 1 hunk FAILED -- saving rejects to file kernel/nvidia-drm/nvidia-drm-drv.c.rej
patching file kernel/nvidia-drm/nvidia-drm-encoder.c
Hunk #1 FAILED at 31.
1 out of 1 hunk FAILED -- saving rejects to file kernel/nvidia-drm/nvidia-drm-encoder.c.rej
patching file kernel/nvidia-drm/nvidia-drm-gem-nvkms-memory.c
Hunk #2 FAILED at 270.
1 out of 2 hunks FAILED -- saving rejects to file kernel/nvidia-drm/nvidia-drm-gem-nvkms-memory.c.rej
patching file kernel/nvidia-uvm/uvm8.c
Hunk #1 FAILED at 172.
Hunk #2 FAILED at 507.
2 out of 2 hunks FAILED -- saving rejects to file kernel/nvidia-uvm/uvm8.c.rej
builder for '/nix/store/7sdgxma5c844z300nbi8a6psz863w2s0-nvidia-x11-390.129-4.19.63.drv' failed with exit code 1
cannot build derivation '/nix/store/r3sml0dfk3b2bl4ggna6b6fxnz4ki2y1-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4vw06q9rq5pv1jh40rzqrqmp9ll0krv3-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z7g1ydrkkbfyfmp49rjn125y7mqsbqw9-linux-4.19.63-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c91il1mkpj689bw2vd5sr8paxcy1m4jw-system-path.drv': 1 dependencies couldn't be built
building '/nix/store/8f6icmp1abmbh0z7ff1smik98ylc01hx-xkb-validated.drv'...
cannot build derivation '/nix/store/3fhs39mq10dwhzcdhxand3bkjk90icap-nixos-system-miskatonic-19.09pre187466.4e8a8a13ef6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3fhs39mq10dwhzcdhxand3bkjk90icap-nixos-system-miskatonic-19.09pre187466.4e8a8a13ef6.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:
1. run `nixos-rebuild switch --upgrade`
2. wait for process to finish
3. receive error

**Expected behavior**

I would expect the process to finish successfully and giving me a newer software bundle.

**Additional context**

I am running currently `nixos-unstable` on older hardware, so I need that driver.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.62, NixOS, 19.09pre186857.239fffc90d7 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre187466.4e8a8a13ef6"`
 - channels(nek0): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65937
