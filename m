From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mariadb produces .pc file with borked includedir=
Date: Sun, 18 Feb 2018 20:26:49 +0000
Message-ID: <35143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35143
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The .pc / pkg-config file from mariadb has wrong includedir= directive:

```
$ grep includedir= $(nix-build -A mariadb)/share/mysql/pkgconfig/mariadb.pc
includedir=${prefix}//nix/store/m55f5pgid0rhvixg16gi1q3yfbdif2kr-mariadb-10.2.12/include/mysql
```

The literal part after "${prefix}" is correct, but _with_ "${prefix}" it most definitely is wrong.

This problem is currently blocking upgrade of ntopng.

## Technical details

[Issue apparent in nixpkgs since a looong time ago, `nix-info` is irrelevant. I wonder why nobody has noticed.]

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35143
