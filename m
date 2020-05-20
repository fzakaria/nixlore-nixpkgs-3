From: "photonsphere-org" <photonsphere-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KMyMoney crashes with coredump at start
Date: Wed, 20 May 2020 13:50:44 +0000
Message-ID: <88433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88433
X-GitHub-Login: photonsphere-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The program core dumps when started. Always.

**To Reproduce**
Steps to reproduce the behavior:
1. Open a terminal window;
2. $ kmymoney
Illegal instruction (core dumped)

**Expected behavior**
Program starts and displays its GUI.

**Screenshots**
It simply prints the message 'Illegal instruction (core dumped)' in the terminal window.

**Additional context**
Tried uninstall and reinstall. And a reboot. The program did work before.

System log:

mei 20 15:41:24 sapientia kernel: traps: .kmymoney-wrapp[5083] trap invalid opcode ip:7f0d99f59ff2 sp:7ffef94b45e8 error:0 in libmpir.so.23.0.3[7f0d99f08000+58000]
mei 20 15:41:24 sapientia systemd[1]: Created slice system-systemd\x2dcoredump.slice.
mei 20 15:41:24 sapientia systemd[1]: Started Process Core Dump (PID 5085/UID 0).
mei 20 15:41:25 sapientia systemd-coredump[5086]: Process 5083 (.kmymoney-wrapp) of user 1000 dumped core.
mei 20 15:41:25 sapientia systemd[1]: systemd-coredump@0-5085-0.service: Succeeded.

**Notify maintainers**

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.41, NixOS, 20.03.1917.82b5f87fcc7 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1917.82b5f87fcc7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88433
