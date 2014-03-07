From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bad example in documentation for boot.loader.grub.extraEntries in the configuration.nix manual
Date: Fri, 07 Mar 2014 10:07:36 +0000
Message-ID: <1891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1891
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entry for boot.loader.grub.extraEntries in the configuration.nix manual gives an example for GRUB 2 that does not work. It mentions 'title WIndows7'. With this example, grub gives an error (something like an invalid command).

```
           ''
           # GRUB 1 example (not GRUB 2 compatible)
           title Windows
             chainloader (hd0,1)+1

           # GRUB 2 example
           menuentry "Windows7" {
             title Windows7
             insmod ntfs
             set root=´(hd1,1)´
             chainloader +1
           }
           ''
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1891
