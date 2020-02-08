From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [19.09] switchboard Sound Settings crashes on open
Date: Sat, 08 Feb 2020 15:05:26 +0000
Message-ID: <79537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79537
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If I navigate to the audio applet, then open Sound Settings, the settings panel for audio force closes. One can also reproduce this behavior when accessing Sound from Pantheon's System Settings control panel.

**To Reproduce**
Steps to reproduce the behavior:
1. Navigate to Sound Settings from the applet or System Settings.
2. Observe crash.

**Logs**
```
Feb 08 15:58:44 nixos kernel: .io.elementary.[4136]: segfault at 8 ip 00007fa1739944d1 sp 00007ffcf0f22150 error 4 in libsound.so[7fa17398d000+10000]
Feb 08 15:58:44 nixos kernel: Code: c3 08 48 8b 48 08 4c 8b 00 31 c0 e8 49 a0 ff ff 49 39 de 75 dc 48 8b 85 88 01 00 00 48 8d 15 9e 9f 00 00 be 80 00 00 00 31 ff <48> 8b 48 08 4c 8b 00 31 c0 e8 21 a0 ff ff 49 8b 45 18 48 8b 78 20
Feb 08 15:58:44 nixos systemd[1]: Started Process Core Dump (PID 4145/UID 0).
Feb 08 15:58:45 nixos systemd-coredump[4146]: Process 4136 (.io.elementary.) of user 1000 dumped core.
Feb 08 15:58:45 nixos systemd[1]: systemd-coredump@5-4145-0.service: Succeeded.
```
**Metadata**
 - host os: `Linux 4.19.92, NixOS, 19.09.1748.ad1e1af5ad3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79537
