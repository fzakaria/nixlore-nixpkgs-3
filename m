From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davmail crash on startup on master
Date: Thu, 14 Mar 2019 23:10:26 +0000
Message-ID: <57673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57673
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I try to run davmail from nixos-unstable it crashes immediately after executing.

Looks similar to https://github.com/NixOS/nixpkgs/issues/52302

ping @Infinisil simply because he said this on IRC:
[18:03] \<infinisil\> aanderse: That doesn't look good, seeing that libc there makes me think it's a libc problem, I think there's been some problems with that in the past

### Steps to reproduce
$(nix-build --no-out-link channel:nixos-unstable -A davmail)/bin/davmail
unpacking 'https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz'...

(java:2454): Gtk-WARNING **: 17:58:11.204: Unable to locate theme engine in module_path: "adwaita",

(java:2454): Gtk-WARNING **: 17:58:11.210: Unable to locate theme engine in module_path: "adwaita",
\#
\# A fatal error has been detected by the Java Runtime Environment:
\#
\#  SIGSEGV (0xb) at pc=0x00007faece0274bd, pid=2454, tid=0x00007faea671d700
\#
\# JRE version: OpenJDK Runtime Environment (8.0_202) (build 1.8.0_202-ga)
\# Java VM: OpenJDK 64-Bit Server VM (25.202-bga mixed mode linux-amd64 compressed oops)
\# Problematic frame:
\# C  [libc.so.6+0x9f4bd]  __memcpy_sse2_unaligned_erms+0xfd
\#
\# Failed to write core dump. Core dumps have been disabled. To enable core dumping, try "ulimit -c unlimited" before starting Java again
\#
\# An error report file with more information is saved as:
\# [/home/aaron/hs_err_pid2454.log](https://github.com/NixOS/nixpkgs/files/2968802/hs_err_pid2454.log)
\#
\# If you would like to submit a bug report, please visit:
\#   http://bugreport.java.com/bugreport/crash.jsp
\# The crash happened outside the Java Virtual Machine in native code.
\# See problematic frame for where to report the bug.
\#
Aborted

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.104, NixOS, 18.09.2327.37694c8cc0e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2327.37694c8cc0e, nixos-unstable-19.09pre172038.5d3fd3674a6"`
 - channels(aaron): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57673
