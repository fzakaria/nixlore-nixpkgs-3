From: "svsdep" <svsdep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keepass plugins don't work since 2.38
Date: Sat, 24 Feb 2018 06:38:04 +0000
Message-ID: <35446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35446
X-GitHub-Login: svsdep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

#34360 removed patches needed for plugins to be detected and loaded by Keepass.

### Steps to reproduce
1. Specify your plugins for Keepass:
```
nixpkgs.config.packageOverrides = pkgs: with pkgs; {
    keepass = pkgs.keepass.override {
        plugins = with pkgs; [
           keepass-keepassrpc
        ];
    };
  };
```
2. Rebuild.
3. See plugins don't load with Keepass.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35446
