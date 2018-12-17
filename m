From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efivar: 36 -> 37
Date: Mon, 17 Dec 2018 02:31:19 +0000
Message-ID: <52322.c447704472@nixpkgs.nixlore.dev>
In-Reply-To: <52322@nixpkgs.nixlore.dev>
References: <52322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52322#issuecomment-447704472
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the build of `efibootmgr`:

```
gcc   -O2 -g -flto -I/build/source/src/include -Werror -Wall -Wextra -Wsign-compare -Wstrict-aliasing -std=gnu11 -fPIC -D_FILE_OFFSET_BITS=64 -D_GNU_SOURCE -DLOCALEDIR=\"/usr/share/locale/\" -DEFIBOOTMGR_VERSION="\"17\"" -DDEFAULT_LOADER=\"\\\\EFI\\\\nixos\\\\grub.efi\"   -I/nix/store/6l9qsl9djfz4k6cwkfcsikhbdphbiisa-efivar-37-dev/include/efivar  -c -o efibootmgr.o efibootmgr.c
efibootmgr.c: In function 'parse_opts':
efibootmgr.c:1541:15: error: conflicting types for 'efi_set_verbose'
    extern int efi_set_verbose(int verbosity, FILE *errlog);
               ^~~~~~~~~~~~~~~
In file included from efibootmgr.c:49:0:
/nix/store/6l9qsl9djfz4k6cwkfcsikhbdphbiisa-efivar-37-dev/include/efivar/efivar.h:231:13: note: previous declaration of 'efi_set_verbose' was here
 extern void efi_set_verbose(int verbosity, FILE *errlog)
             ^~~~~~~~~~~~~~~
make[1]: *** [/build/source/Make.rules:32: efibootmgr.o] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:12: all] Error 2
builder for '/nix/store/27ww8lczlkmnmg6wbwbawfvw98j7c61a-efibootmgr-17.drv' failed with exit code 2
```
