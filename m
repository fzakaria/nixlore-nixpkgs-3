From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] memtest86+: fix reboot issues
Date: Fri, 27 Feb 2015 20:35:16 +0000
Message-ID: <6593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6593
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As reported in #6145, memtest86+ currently does not work correctly. Booting into the menu works, but after that any user operation results in a reboot. This is due to an incompatiblity with GCC.

~~In this PR it's using the prebuilt binary of memtest86+ instead of trying to compile it.~~

~~Alternatively the source of memtest86+ could be patched. This is what Fedora has done, so we can reuse their patches. However, since we cannot automatically test memtest86+ and it isn't depending on anything at runtime, I thought it would be ok to use the prebuilt binary.~~

This PR reuses the patches from Fedora.

More information:
https://bugzilla.redhat.com/show_bug.cgi?id=1108079
https://bugzilla.redhat.com/show_bug.cgi?id=1013110
http://koji.fedoraproject.org/koji/buildinfo?buildID=586907

I tried to test this using just qemu, but that didn't work somehow. Instead I used the following script:
```
fallocate -l 8M /tmp/memtest.img
mkfs.vfat /tmp/memtest.img
mcopy -i /tmp/memtest.img result/memtest.bin ::memtest.bin
cat > /tmp/syslinux.cfg << EOF
DEFAULT memtest
LABEL memtest
  MENU LABEL Memtest86+
  LINUX memtest.bin
EOF
mcopy -i /tmp/memtest.img /tmp/syslinux.cfg ::syslinux.cfg
syslinux /tmp/memtest.img
qemu-system-x86_64 -hda /tmp/memtest.img
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6593
base-commit: 568df3f4a9b5da7f4be075c6a15219ac5c492c4c
