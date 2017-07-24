From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gddccontrol from ddccontrol segfaults
Date: Mon, 24 Jul 2017 15:40:13 +0000
Message-ID: <27612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27612
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The GUI `gddccontrol` for `ddccontrol` fails to start with the following error:

```
gddccontrol: Relink `/nix/store/13frz5shwmjdsbww7zbg0ki9rycx74zh-ddccontrol-0.4.2/lib/libddccontrol.so.0' with `/nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libpthread.so.0' for IFUNC symbol `system'
/run/user/1000/nix-shell.QtQeI0/rc: line 1: 14838 Segmentation fault      gddccontrol
```

`ddccontrol` itself works fine.

### Steps to reproduce

    nix-shell -p ddccontrol --run "gddccontrol"

## Technical details

* System: NixOS 17.03.1584.48ecdcf598 (Gorilla)
* Nix version: 1.11.11
* Nixpkgs version: 17.03.1596.8d9c8383f9
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27612
