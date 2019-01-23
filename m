From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemtap: --ldd skipped: unsupported interpreter
Date: Wed, 23 Jan 2019 17:00:03 +0000
Message-ID: <54503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54503
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

SystemTap will not load data from dynamic libraries, because it does not trust NixOS dynamic linker.

### Steps to reproduce

```
$ sudo stap -d /bin/ls --ldd -e 'probe process("ls").function("xmalloc") {print_usyms(ubacktrace())}' -d /nix/store/fivq0nbggp4y8mhy3ixprqd7qyn1hy2j-glibc-2.27/lib/libc-2.27.so -c "ls /"   
WARNING: module /nix/store/alv34l2647n40h7svsrd52hjq28b399q-coreutils-8.30/bin/coreutils --ldd skipped: unsupported interpreter: /nix/store/fivq0nbggp4y8mhy3ixprqd7qyn1hy2j-glibc-2.27/lib/ld-linux-x86-64.so.2
WARNING: module /nix/store/fivq0nbggp4y8mhy3ixprqd7qyn1hy2j-glibc-2.27/lib/libc-2.27.so --ldd skipped: unsupported interpreter: /nix/store/fivq0nbggp4y8mhy3ixprqd7qyn1hy2j-glibc-2.27/lib/ld-linux-x86-64.so.2
bin  boot  dev  etc  home  lib64  lost+found  mnt  nix  opt  proc  root  run  sys  test.keytab  tmp  usr  var
 0x4bcc70 : xmalloc+0x0/0x20 [...lv34l2647n40h7svsrd52hjq28b399q-coreutils-8.30/bin/coreutils]
 0x4bce84 : xmemdup+0x14/0x30 [...lv34l2647n40h7svsrd52hjq28b399q-coreutils-8.30/bin/coreutils]
```

## Technical details

The relevant source code is https://sourceware.org/git/gitweb.cgi?p=systemtap.git;a=blob;f=dwflpp.cxx;hb=c8084763b75fe4c8c61a0ddfa69e2d13f04de18e#l1271

```
1271   if (interpreter.length() == 0)
1272     return;
1273   // If it gets cumbersome to maintain this whitelist, we could just check for
1274   // startswith("/lib/ld") || startswith("/lib64/ld"), and trust that no admin
1275   // would install untrustworthy loaders in those paths.
1276   // See also http://sourceware.org/git/?p=glibc.git;a=blob;f=shlib-versions;hb=HEAD
1277   if (interpreter != "/lib/ld.so.1"                     // s390, ppc
1278       && interpreter != "/lib/ld64.so.1"                // s390x, ppc64
1279       && interpreter != "/lib64/ld64.so.1"
1280       && interpreter != "/lib/ld-linux-ia64.so.2"       // ia64
1281       && interpreter != "/emul/ia32-linux/lib/ld-linux.so.2"
1282       && interpreter != "/lib64/ld-linux-x86-64.so.2"   // x8664
1283       && interpreter != "/lib/ld-linux.so.2"            // x86
1284       && interpreter != "/lib/ld-linux.so.3"            // arm
1285       && interpreter != "/lib/ld-linux-armhf.so.3"      // arm
1286       && interpreter != "/lib/ld-linux-aarch64.so.1"    // arm64
1287       && interpreter != "/lib64/ld64.so.2"              // ppc64le
1288       )
1289     {
1290       sess.print_warning (_F("module %s --ldd skipped: unsupported interpreter: %s",
1291                                module_name.c_str(), interpreter.c_str()));
1292       return;
1293     }
```

This obviously wont' work on NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54503
