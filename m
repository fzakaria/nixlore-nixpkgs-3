From: "test-account-0" <test-account-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot create a thin volume
Date: Sat, 02 Apr 2016 14:27:18 +0000
Message-ID: <14394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14394
X-GitHub-Login: test-account-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel:  4.4.6  1-NixOS
- System:  NixOS 16.03.498.f8a5d1e
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.498.f8a5d1e"
## Issue

This command:

```
lvcreate -V 200G -T vgthin/thinpool -n backup
```

complains that it cannot create a thin volume.
Also it does not load kernel module dm-thin-pool.
### Expected result

I expected that thin volume will be created.
### Actual result

  /usr/sbin/thin_check: execvp failed: No such file or directory
  WARNING: Integrity check of metadata for pool vgthin/thinpool failed.
  /usr/sbin/thin_check: execvp failed: No such file or directory
  Check of pool vgthin/thinpool failed (status:2). Manual repair required!
  Failed to activate thin pool vgthin/thinpool.
### Steps to reproduce

Just run the command.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14394
