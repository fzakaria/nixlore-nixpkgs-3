From: "fishi0x01" <fishi0x01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] burpsuite: fix coredump on jre8
Date: Sat, 25 Jan 2020 21:52:08 +0000
Message-ID: <78485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78485
X-GitHub-Login: fishi0x01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Getting SIGSEGV when starting burp with `JRE 8.0_222`.
When using `jdk12` the jar starts without any problems.

Coredump of the SIGSEGV with `JRE 8.0_222`:
```
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007fd404020adf, pid=29473, tid=0x00007fd400b1d700
#
# JRE version: OpenJDK Runtime Environment (8.0_222) (build 1.8.0_222-ga)
# Java VM: OpenJDK 64-Bit Server VM (25.222-bga mixed mode linux-amd64 compressed oops)
# Problematic frame:
# C  [libc.so.6+0x152adf]  __memmove_avx_unaligned_erms+0x12f
```
###### Things done
Use `jdk12` instead of `jre`. I know that `jre` is the officially recommended way, however it doesn't work for me. Further, I adjusted the sha256 sum (taken from official website (https://portswigger.net/burp/communitydownload) and verified locally)

Tested locally on `Ubuntu18.04`. Installed via:
```
nix-env -f $NIXPKGS -iA burpsuite
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78485
base-commit: 20bbe6cba68fb9d37b5d0e373b6180dce2961e0d
