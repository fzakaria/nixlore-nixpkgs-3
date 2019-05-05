From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frostwire-bin: 6.7.4 -> 6.8.3
Date: Sun, 05 May 2019 18:40:35 +0000
Message-ID: <60971.r233792601@nixpkgs.nixlore.dev>
In-Reply-To: <60971@nixpkgs.nixlore.dev>
References: <60971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60971#pullrequestreview-233792601
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds, but fails to run on Ubuntu. Not sure if this is specific to my setup. built and tested via nix-review.
```
FrostWire version 6.7.9 build 277
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007eff691989f3, pid=32694, tid=0x00007eff493d9700
#
# JRE version: OpenJDK Runtime Environment (8.0_212) (build 1.8.0_212-ga)
# Java VM: OpenJDK 64-Bit Server VM (25.212-bga mixed mode linux-amd64 compressed oops)
# Problematic frame:
# C  [libc.so.6+0x1529f3]  __memmove_avx_unaligned_erms+0x13
#
# Failed to write core dump. Core dumps have been disabled. To enable core dumping, try "ulimit -c unlimited" before starting Java again
#
# An error report file with more information is saved as:
# /tmp/hs_err_pid32694.log
#
# If you would like to submit a bug report, please visit:
#   http://bugreport.java.com/bugreport/crash.jsp
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
/nix/store/c74ckmmmx4xrc6qafwizq28ll734x2hm-frostwire-6.7.9/share/java/frostwire: line 158: 32694 Aborted                 (core dumped) ${JAVA_PROGRAM_DIR}java -Djava.library.path=. -jar frostwire.jar $1


******************************************************************
Something went wrong with FrostWire.
Maybe you're using the wrong version of Java?
(FrostWire is tested against and works best with with Sun's JRE, Java 1.7+)
The version of Java in your PATH is:
openjdk version "1.8.0_212"
OpenJDK Runtime Environment (build 1.8.0_212-ga)
OpenJDK 64-Bit Server VM (build 25.212-bga, mixed mode)
```
