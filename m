From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "No space left on device" running out of Inodes on server
Date: Sun, 02 Feb 2020 19:14:02 +0000
Message-ID: <79109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79109
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
So I have several servers running on NixOS some use ext4 and some use zfs.
Note: I have `system.autoUpgrade.enable = true;` enabled on all of them.
On my ext4 servers I had a problem every set interval of 5-6 months where I had services failing silently or emails being undelivered. The machine would tell me that it had no space left on device, but inspecting it with `df -h` it told me that there was still more then enough space available. 
So I did a manual `nix-collect-garbage -d` an everything worked again.
So I just enabled `nix.gc.automatic` in hope that this would fix the problem but 5-6 months later I got it again. Turns out my inodes where depleted. A detailed explanation can be found here: https://www.ivankuznetsov.com/2010/02/no-space-left-on-device-running-out-of-inodes.html

**Expected behavior**
Because many people will run into this issue who do not use zfs, I suggest to document this problem in the manual and to make this the default `nix.gc.options = "--delete-older-than 60d";` in automatic garbage collection. 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.15-hardened, NixOS, 19.09.1993.d3d2de8b99b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1993.d3d2de8b99b, nixos-unstable-20.03pre208413.e1eedf29e5d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79109
