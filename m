From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java version shipped with android studio not runnable
Date: Wed, 07 Aug 2019 23:11:35 +0000
Message-ID: <66293.c519301285@nixpkgs.nixlore.dev>
In-Reply-To: <66293@nixpkgs.nixlore.dev>
References: <66293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66293#issuecomment-519301285
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That java executable is run in an FHS environment (it's own chroot env, where lib paths and such look like a normal linux and don't have to be patched). Inside that environment, the java executable runs fine (the problem is the interpreter), you can see this in the segment you pasted:
```
$ file /nix/store/nzk9d8lrf834rpnf6kyfnx9p2llhxf1g-android-studio-stable-3.4.2.0/jre/bin/java
/nix/store/nzk9d8lrf834rpnf6kyfnx9p2llhxf1g-android-studio-stable-3.4.2.0/jre/bin/java: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.24, not stripped
```
And you can probably just run it inside the android-studio terminal.

Why it doesn't compile is probably a different issue, it could be for example env variables like JAVA_HOME or such leaking which gradle might pick up, or a gradle.properties or other gradle config misconfiguration, or your SDK installs might not be "nix compatible" (I'm not certain non-nix android-studio SDK installs can be shared).

My suggestion is to try with a fresh android-studio config (eg .Android-Studio*) and clean env and probably a dummy project and see if it still fails.

Also, those reproduction steps are nice, however not exactly reproducible because "with import <nixpkgs> {}" depends on your system configuration, it would be better to provide a fixed revision of that, or just use/mention the latest 19.03 or whichever channel.
