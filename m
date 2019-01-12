From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5.qtbase.x86_64-darwin is blocking nixpkgs-unstable
Date: Sat, 12 Jan 2019 12:44:33 +0000
Message-ID: <53841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53841
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`qt5.qtbase` is broken on darwin, it requires an updated patch:
```
patching file src/plugins/platforms/cocoa/qcocoawindow.mm
Hunk #1 FAILED at 404.
1 out of 1 hunk FAILED -- saving rejects to file src/plugins/platforms/cocoa/qcocoawindow.mm.rej
```

Full log: https://hydra.nixos.org/build/86897477/nixlog/1

Failure intrudoced in https://github.com/NixOS/nixpkgs/pull/52006

Blocks trunk through `qt5.qtmultimedia`: https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-constituents

cc @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53841
