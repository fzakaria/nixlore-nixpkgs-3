From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidiaLegacy390 fails to build with linux_latest
Date: Sun, 21 Jul 2019 11:32:39 +0000
Message-ID: <65219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65219
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On my machine using nixos-unstable the upgrade process does not finish due to following error:

```
/build/kernel/nvidia-uvm/uvm8_tools.c:207:13: error: conflicting types for 'put_user_pages'
 static void put_user_pages(struct page **pages, NvU64 page_count)
             ^~~~~~~~~~~~~~
In file included from /build/kernel/common/inc/nv-pgprot.h:17:0,
                 from /build/kernel/common/inc/nv-linux.h:20,
                 from /build/kernel/nvidia-uvm/uvm_linux.h:41,
                 from /build/kernel/nvidia-uvm/uvm_common.h:48,
                 from /build/kernel/nvidia-uvm/uvm8_tools.c:23:
/nix/store/bbinqzylgdar5miiarys92z1vyj86026-linux-5.2-dev/lib/modules/5.2.0/source/include/linux/mm.h:1075:6: note: previous declaration of 'put_user_pages' was here
 void put_user_pages(struct page **pages, unsigned long npages);
      ^~~~~~~~~~~~~~
```

### Steps to reproduce

* run `nixos-rebuild switch --upgrade`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.16, NixOS, 19.09pre184855.beff2f8d75e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre185259.362be9608c3"`
 - channels(nek0): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65219
