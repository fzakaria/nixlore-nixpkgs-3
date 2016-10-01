From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus does not work with any toolkit
Date: Sat, 01 Oct 2016 15:48:06 +0000
Message-ID: <19134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19134
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

ibus does not work with GTK 2, GTK 3, or Qt 5.
## Reproduce

I have the following in `configuration.nix`:

```
  i18n.inputMethod = {
    enabled = "ibus";
    ibus.engines = with pkgs.ibus-engines; [ table table-others ];
  };
```

The ibus icon appears in my system tray and I can use the keyboard shortcut to select input methods, but they do not have any effect in any application.
## Details
- System: NixOS 16.09.git.6c34d85 (Flounder)
- Nix version: nix-env (Nix) 1.12pre4523_3b81b26
## Related
#17277 #11558

Attn. @ericsagnes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19134
