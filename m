From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify segfaults because of gdk-pixbuf
Date: Fri, 01 Feb 2019 13:51:30 +0000
Message-ID: <55048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55048
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Spotify segfaults upon start since b9d77e9f518cb2986c093ee53250ec284d855c8a introduced in #45950, as determined by git bisect.
strace shows that it has to do something with gdk-pixbuf locales:
```
openat(AT_FDCWD, "/nix/store/zz5hx05f0kbjcrfx8w0yywyrmy49l4pr-gdk-pixbuf-2.38.0/share/locale/en_US.UTF-8/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/zz5hx05f0kbjcrfx8w0yywyrmy49l4pr-gdk-pixbuf-2.38.0/share/locale/en_US.utf8/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/zz5hx05f0kbjcrfx8w0yywyrmy49l4pr-gdk-pixbuf-2.38.0/share/locale/en_US/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/zz5hx05f0kbjcrfx8w0yywyrmy49l4pr-gdk-pixbuf-2.38.0/share/locale/en.UTF-8/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/zz5hx05f0kbjcrfx8w0yywyrmy49l4pr-gdk-pixbuf-2.38.0/share/locale/en.utf8/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/zz5hx05f0kbjcrfx8w0yywyrmy49l4pr-gdk-pixbuf-2.38.0/share/locale/en/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
```

cc: @jtojnar @edolstra @timokau @ftrvxmtrx @sheenobu @laMudri

### Steps to reproduce
Run `spotify`.


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0, NixOS, 18.09.2078.54e78e87b09 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2078.54e78e87b09, nixos-unstable-19.03pre166987.bc41317e243"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55048
