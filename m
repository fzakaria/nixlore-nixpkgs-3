From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Aerc puts store references into the default config
Date: Wed, 19 Jun 2019 03:29:20 +0000
Message-ID: <63499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63499
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`aerc` has custom filters, and the default behaviour on first launch is to put the data directory in the ~/.config/aerc/aerc.conf file, like so:

```
...
[filters]
subject,~^\[PATCH=/nix/store/kvgcaxjq8z2va3i7dplwrxrvyrv5dxfi-aerc-0.1.1/share/aerc/filters/hldiff.py
text/html=/nix/store/kvgcaxjq8z2va3i7dplwrxrvyrv5dxfi-aerc-0.1.1/share/aerc/filters/html
text/*=/nix/store/kvgcaxjq8z2va3i7dplwrxrvyrv5dxfi-aerc-0.1.1/share/aerc/filters/plaintext.py
```

These paths will break on an update to aerc.

I'm the maintainer, but I'm not exactly sure what the best way to fix this with Nix is.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63499
