From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idea-community 2018.1 and primusrun (NVIDIA Optimus): Java segfault
Date: Mon, 11 Jun 2018 09:18:23 +0000
Message-ID: <39361.c396177921@nixpkgs.nixlore.dev>
In-Reply-To: <39361@nixpkgs.nixlore.dev>
References: <39361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39361#issuecomment-396177921
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same story with `idea-community-2018.1.4`

`primusrun idea-community` results in:

```shell
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007fc71f749af4, pid=2451, tid=0x00007fc6c0e2c700
#
# JRE version: OpenJDK Runtime Environment (8.0_152-b20) (build 1.8.0_152-release-1136-b20)
# Java VM: OpenJDK 64-Bit Server VM (25.152-b20 mixed mode linux-amd64 compressed oops)
# Problematic frame:
# C  [libpthread.so.0+0x9af4]  pthread_mutex_lock+0x4
#
# Failed to write core dump. Core dumps have been disabled. To enable core dumping, try "ulimit -c unlimited" before starting Java again
#
# An error report file with more information is saved as:
# /home/user/java_error_in_IDEA_2451.log
#
# If you would like to submit a bug report, please visit:
#   http://bugreport.java.com/bugreport/crash.jsp
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
/nix/store/bn9lsvz4yp7csxwd9qa1rqwsm997n5jk-idea-community-2018.1.4/idea-community-2018.1.4/bin/idea.sh: line 214:  2451 Aborted                 "$JAVA_BIN" -classpath "$CLASSPATH" ${VM_OPTIONS} "-XX:ErrorFile=$HOME/java_error_in_IDEA_%p.log" "-XX:HeapDumpPath=$HOME/java_error_in_IDEA.hprof" -Didea.paths.selector=IdeaIC2018.1 "-Djb.vmOptionsFile=$VM_OPTIONS_FILE" ${IDE_PROPERTIES_PROPERTY} -Didea.platform.prefix=Idea -Didea.jre.check=true com.intellij.idea.Main "$@"

```
