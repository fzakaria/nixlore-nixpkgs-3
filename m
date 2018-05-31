From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pass: extensions have wrong $PASSWORD_STORE_DIR
Date: Thu, 31 May 2018 18:16:17 +0000
Message-ID: <41323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41323
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pass` extensions like `pass-import` and `pass-audit` give the error `Error: password store not initialized` because wrapping the program causes the environment variable `PREFIX` set by the main pass script to be lost when calling the extension script.

### Steps to reproduce

```
$ pass import -p Import keepass pass.xml
 [x] Error: password store not initialized
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.5.0, macOS 10.13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(jake): `""`
 - channels(root): `"nixpkgs-18.09pre140731.c29d2fde74d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41323
