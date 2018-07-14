From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fan on Thinkpad x270 often locks at maximum speed after resume from suspend
Date: Sat, 14 Jul 2018 10:54:02 +0000
Message-ID: <43517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43517
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The fan in my x270 regularly spins up to its maximum speed and keeps running at that speed, after I resume from a (lid-closing-induced) suspend-to-RAM. This is a [known kernel issue](https://bugzilla.kernel.org/show_bug.cgi?id=191181), and this report mostly serves as a tracking issue. Repeatedly suspending and resuming usually makes the fan behave again.

There are some claims of patches in the kernel, but it still occurs on NixOS 18.03 with 4.14.55 for me. On 17.09, this issue did not exist.

### Steps to reproduce

1. Close lid, wait for system to suspend
2. Open lid

Repeat until fan spins up to maximum speed after opening.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.55, NixOS, 18.03.132865.411cc559c05 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43517
