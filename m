From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Mon, 10 Mar 2014 13:53:40 +0000
Message-ID: <1187.c37183834@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-37183834
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this latest push I have also added a fix for OpenJDK. This one was a real pain to fix, as in addition to the final PaX markings, I also had to PaX mark the Java binary and some kind of interim virtual machine **during** the build process, which was rather complicated to understand.

Furthermore, `ldd` was not working on PaX-marked binaries because the ELF loader itself does not use an executable stack, but it was trying to change the permission bits of the stack in order to load the java binary, which failed due to the PaX protections. This caused the OpenJDK build to fail at the end.

Applying the PaX patch to binutils fixed this problem. The binutils patch makes the linker automatically create a default ELF program header for the PaX flags whenever a binary is linked, as if the user had ran `paxctl -zxe <binary>` (the -z flag clears the flags, the -x disables RANDEXEC, which is deprecated and doesn't exist anymore, and the -e disables EMUTRAMP, which is only needed for compatibility with certain binaries). BTW, Hardened Gentoo also uses this patch on their binutils.

This ELF program header is ignored in normal kernels, but the grsecurity kernel uses it to determine whether it needs to disable some protection in a binary (for compatibility reasons).

Furthermore, I have changed the `paxmark` function to first set the PaX flags exactly as the linker creates them (-zex), instead of setting all the PaX flags explicitly (i.e. -PeMRXS). This matches the binutils patch behavior as well as the Hardened Gentoo behavior, and therefore it makes debugging easier, as comparing behavior with Hardened Gentoo has been very helpful in determining why something is failing.

One final remark is that we should transition away from vanilla OpenJDK and use icedtea instead, as the former has plenty of security vulnerabilities, while the latter not only is updated regularly with security fixes, but it also has additional functionality such as a `javaws` (Java Web Start) binary and a browser plugin. I intend to fix this soon, as I really need a working `javaws` binary.
