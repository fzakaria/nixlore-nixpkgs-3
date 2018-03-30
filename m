From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Remove Java 7 and Java 9, bootstrap JDK 10 via JDK 10
Date: Fri, 30 Mar 2018 15:38:40 +0000
Message-ID: <38097.c377551987@nixpkgs.nixlore.dev>
In-Reply-To: <38097@nixpkgs.nixlore.dev>
References: <38097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38097#issuecomment-377551987
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the doc building failed or something? But I have no clue how!

```
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007ffff7469872, pid=18114, tid=140736692631296
#
# JRE version: OpenJDK Runtime Environment (8.0_40) (build 1.8.0_40-27)
# Java VM: OpenJDK 64-Bit Server VM (25.40-b25 mixed mode linux-amd64 compressed oops)
# Problematic frame:
# C  [libc.so.6+0x7c872]  _int_free+0x5c2
#
# Failed to write core dump. Core dumps have been disabled. To enable core dumping, try "ulimit -c unlimited" before starting Java again
#
# An error report file with more information is saved as:
# /build/jdk8u-jdk8u172-b02/make/hs_err_pid18114.log
Compiled method (c1)   16742 2487       3       com.sun.tools.javadoc.DocImpl::comment (104 bytes)
 total in heap  [0x00007fffe1578490,0x00007fffe1579f28] = 6808
 relocation     [0x00007fffe15785b8,0x00007fffe15786f8] = 320
 main code      [0x00007fffe1578700,0x00007fffe15795c0] = 3776
 stub code      [0x00007fffe15795c0,0x00007fffe15796d8] = 280
 metadata       [0x00007fffe15796d8,0x00007fffe1579748] = 112
 scopes data    [0x00007fffe1579748,0x00007fffe1579c08] = 1216
 scopes pcs     [0x00007fffe1579c08,0x00007fffe1579e88] = 640
 dependencies   [0x00007fffe1579e88,0x00007fffe1579ea0] = 24
 nul chk table  [0x00007fffe1579ea0,0x00007fffe1579f28] = 136
Compiled method (c1)   16742 2487       3       com.sun.tools.javadoc.DocImpl::comment (104 bytes)
 total in heap  [0x00007fffe1578490,0x00007fffe1579f28] = 6808
 relocation     [0x00007fffe15785b8,0x00007fffe15786f8] = 320
 main code      [0x00007fffe1578700,0x00007fffe15795c0] = 3776
 stub code      [0x00007fffe15795c0,0x00007fffe15796d8] = 280
 metadata       [0x00007fffe15796d8,0x00007fffe1579748] = 112
 scopes data    [0x00007fffe1579748,0x00007fffe1579c08] = 1216
 scopes pcs     [0x00007fffe1579c08,0x00007fffe1579e88] = 640
 dependencies   [0x00007fffe1579e88,0x00007fffe1579ea0] = 24
 nul chk table  [0x00007fffe1579ea0,0x00007fffe1579f28] = 136
#
# If you would like to submit a bug report, please visit:
#   http://bugreport.java.com/bugreport/crash.jsp
#
```

The only thing I can think of is if b2b98b87d1ef1a114eccd675ad85d188aef45acc somehow has changed something, but I can't really imagine how, since otherwise I don't think any JDK 8 rebuild would have happened at all!

Maybe it had an OOM?
