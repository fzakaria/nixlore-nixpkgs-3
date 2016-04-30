From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Java segfaults when running JOSM
Date: Sat, 30 Apr 2016 17:15:29 +0000
Message-ID: <15117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15117
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In 16.03 or master I encounter a segfault when running the JOSM application (note, I'm the maintainer of the josm package). The stderr output is as follows:

```
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x0000000000000000, pid=7864, tid=140461302941440
#
# JRE version: OpenJDK Runtime Environment (8.0_76) (build 1.8.0_76-00)
# Java VM: OpenJDK 64-Bit Server VM (25.76-b00 mixed mode linux-amd64 compressed oops)
# Problematic frame:
# C  0x0000000000000000
#
# Core dump written. Default location: /home/rycee/core or core.7864
#
# An error report file with more information is saved as:
# /home/rycee/hs_err_pid7864.log
#
# If you would like to submit a bug report, please visit:
#   http://bugreport.java.com/bugreport/crash.jsp
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
```

and the `hs_err_pid7864.log` file is available as a gist: https://gist.github.com/rycee/74b8a7b92b85a0bb7b6f737c494432d6

I bisected this issue as JOSM has previously worked. Unfortunately I couldn't narrow it down to a single commit since it would require building everything multiple times and my laptop cannot cope. However, it does seem related to the binutils update from 2.23.1 to 2.26. These are the three possible first bad commits:

> only skipped commits left to test
> possible first bad commit: [2040a9ac574fffd36fe20130897ccec2d5928827] stdenv-linux: Ensure binutils comes before bootstrapTools in $PATH
> possible first bad commit: [559ecc92127873d2075dc1c24dad986bc1ff868a] stdenv-linux: Avoid building m4/bison twice
> possible first bad commit: [817145ebbce3c69f0ace4f356103514b5b601bec] binutils: 2.23.1 -> 2.26
### Steps to reproduce

In 16.03 or master run `nix-shell -p josm --command josm`.
## Technical details
- System: 16.03.659.011ea84 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.659.011ea84 (problem also found in master, see description)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15117
