From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xwayland: symlink causes nixos-rebuild to fail
Date: Mon, 07 Nov 2016 12:47:33 +0000
Message-ID: <20235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20235
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A [symlink to /var/tmp](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/servers/x11/xorg/xwayland.nix#L28) in the xwayland package output causes nixos-rebuild to fail due to permission issues, since /var/tmp contains private directories (mode 700)

```
# ls -l /nix/store/ispxspmf82g4wydmpsx3s8v6x106j5v4-xwayland-1.18.3/share/X11/xkb
total 4,0K
lrwxrwxrwx 1 root root 8 Jan  1  1970 compiled -> /var/tmp
```

### Steps to reproduce

```
# nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
...
building path(s) ‘/nix/store/zp8ckfixvmyzy9nb5s03il74psgynfqd-system-path’
...
cannot open `/nix/store/ispxspmf82g4wydmpsx3s8v6x106j5v4-xwayland-1.18.3/share/X11/xkb/compiled/systemd-private-66f44e4416bd44f2973a22015a841675-tor.service-7WtqoN': Permission denied at /nix/store/9g4wc31j7a2xp22xpgwr0qssfxahx
dzl-builder.pl line 58.

```

## Technical details

* System: NixOS 16.09
* Nix version: 1.11.4
* Nixpkgs version: 16.09.901.9902430

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20235
