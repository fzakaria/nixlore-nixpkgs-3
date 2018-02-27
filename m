From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?GnuCash=E2=80=99s_looks_for_gsettings-schemas_in_a_wrong_place?=
Date: Tue, 27 Feb 2018 20:54:44 +0000
Message-ID: <35899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35899
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Tries to open:
* `/nix/store/af0fwrbbf0nvi982g4vrrzd43m6rnf2j-gnucash-2.6.18-1/share/glib-2.0/schemas/gschemas.compiled`

instead of the correct:

* `/nix/store/af0fwrbbf0nvi982g4vrrzd43m6rnf2j-gnucash-2.6.18-1/share/gsettings-schemas/gnucash-2.6.18-1/glib-2.0/schemas/gschemas.compiled`

Running it like that works:
```
$ XDG_DATA_DIRS=/nix/store/af0fwrbbf0nvi982g4vrrzd43m6rnf2j-gnucash-2.6.18-1/share/gsettings-schemas/gnucash-2.6.18-1:$XDG_DATA_DIRS gnucash
```
### Steps to reproduce
```
$ nix-shell -p gnucash26 -p strace --run 'strace gnucash' -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/327a84749ed48a20736fdf20b9dd4f5723b01912.tar.gz
…
futex(0x7fc67508ee28, FUTEX_WAKE_PRIVATE, 2147483647) = 0
openat(AT_FDCWD, "/usr/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nnmharr2m3mivqama04l7rxb7dgln267-glib-2.54.3/lib/charset.alias", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/usr/local/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/current-system/sw/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/var/nix/profiles/default/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/m/.nix-profile/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/per-user-pkgs/m/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/profiles-/per-user/m/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver-32/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/af0fwrbbf0nvi982g4vrrzd43m6rnf2j-gnucash-2.6.18-1/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/m/.local/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
futex(0x7fc67508ee28, FUTEX_WAKE_PRIVATE, 2147483647) = 0
openat(AT_FDCWD, "/etc/localtime", O_RDONLY) = 6
fstat(6, {st_mode=S_IFREG|0444, st_size=2705, ...}) = 0
mmap(NULL, 2705, PROT_READ, MAP_PRIVATE, 6, 0) = 0x7fc6794af000
close(6)                                = 0
munmap(0x7fc6794af000, 2705)            = 0
fstat(3, {st_mode=S_IFREG|0600, st_size=0, ...}) = 0
write(3, "* 21:36:32 OTHER <GLib-GIO> No G"..., 77) = 77
--- SIGTRAP {si_signo=SIGTRAP, si_code=SI_KERNEL} ---
+++ killed by SIGTRAP +++
…
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 17.09.2987.59890bb1351 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2987.59890bb1351"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35899
