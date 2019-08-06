From: "simeoncarstens" <simeoncarstens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gephi: SIGSEGV error while loading GUI
Date: Tue, 06 Aug 2019 15:43:35 +0000
Message-ID: <66214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66214
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gephi` crashes with the following error:

```
(process:31018): Gtk-WARNING **: 17:31:21.125: Locale not supported by C library.
	Using the fallback 'C' locale.

(java:31018): Gtk-WARNING **: 17:31:21.134: Unable to locate theme engine in module_path: "adwaita",

(java:31018): Gtk-WARNING **: 17:31:21.138: Unable to locate theme engine in module_path: "adwaita",
Gtk-Message: 17:31:21.138: Failed to load module "canberra-gtk-module"
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007fa00fadfb0f, pid=31018, tid=0x00007f9fe9cde700
#
# JRE version: OpenJDK Runtime Environment (8.0_212) (build 1.8.0_212-ga)
# Java VM: OpenJDK 64-Bit Server VM (25.212-bga mixed mode linux-amd64 compressed oops)
# Problematic frame:
# C  [libc.so.6+0x152b0f]  __memmove_avx_unaligned_erms+0x12f
#
# Failed to write core dump. Core dumps have been disabled. To enable core dumping, try "ulimit -c unlimited" before starting Java again
#
# An error report file with more information is saved as:
# /home/simeon/projects/standard.ai/hs_err_pid31018.log
#
# If you would like to submit a bug report, please visit:
#   http://bugreport.java.com/bugreport/crash.jsp
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
/nix/store/j46h7kal08f2iwfa9jc38ziq3lp0hh0z-gephi-0.9.2/bin/../platform/lib/nbexec: line 470: 31018 Aborted                 (core dumped) 
```
Steps to reproduce: Run `nix-shell -p gephi --command gephi`

Metadata:
```
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.0-20-generic, Ubuntu, 19.04 (Disco Dingo)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(simeon): `"nixpkgs-19.03.173245.fa561021eb6"`
 - nixpkgs: `/home/simeon/.nix-defexpr/channels/nixpkgs`
```

Can be reproduced on the same hardware (Dell XPS-13) with Ubuntu 16.04.
Related, maybe the same, issue: https://github.com/NixOS/nixpkgs/issues/54278 (same stack trace)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66214
