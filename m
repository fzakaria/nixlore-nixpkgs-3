From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add mailnag package
Date: Wed, 10 Jun 2015 21:18:57 +0000
Message-ID: <8279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8279
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mailnag is a mail notification daemon. I've tested this package for about one week and it works well. Anyway, it seems like there is an interesting race condition bug. I've discovered that mailnag sometimes doesn't find its own plugins. The build output differentiates from time to time:

`nix-build -A mailnag && result/bin/mailnag-config`, click on `Plugins` to check which plugins were found. Finally a `nix-store --delete --ignore-liveness $output` and build the package again. Repeat it ~10 times.

I've already diffed the outputs:
```
$ diff -r mailnag-broken/ mailnag-working/
diff -r mailnag-broken/lib/python2.7/site-packages/Mailnag/common/dist_cfg.py mailnag-working/lib/python2.7/site-packages/Mailnag/common/dist_cfg.py
44c44
< LOCALE_DIR = '/usr/share/locale'

---
> LOCALE_DIR = '/nix/store/dz0zsmm4plj2h9d3jp7mf3a9xrvi5z4x-python2.7-mailnag-1.1.0/share/locale'
48c48
< LIB_DIR = '/usr/lib/python2.7/site-packages/Mailnag'

---
> LIB_DIR = '/nix/store/dz0zsmm4plj2h9d3jp7mf3a9xrvi5z4x-python2.7-mailnag-1.1.0/lib/python2.7/site-packages/Mailnag'
52c52
< BIN_DIR = '/usr/bin'

---
> BIN_DIR = '/nix/store/dz0zsmm4plj2h9d3jp7mf3a9xrvi5z4x-python2.7-mailnag-1.1.0/bin'
Binary files mailnag-broken/lib/python2.7/site-packages/Mailnag/common/dist_cfg.pyc and mailnag-working/lib/python2.7/site-packages/Mailnag/common/dist_cfg.pyc differ
```
(the hashes of the derivatons are identical - /nix/store/dz0zsmm4plj2h9d3jp7mf3a9xrvi5z4x-python2.7-mailnag-1.1.0 in my case)

CC: @domenkozar @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8279
base-commit: c72bbc5b8eb135d13fa38a5ad7754df19c8d7f66
