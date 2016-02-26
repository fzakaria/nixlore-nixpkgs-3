From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `giomodule.cache` conflict / collision
Date: Fri, 26 Feb 2016 15:49:57 +0000
Message-ID: <13488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13488
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: 3.18.25
- System: 15.09.git.e83aed4 (Dingo)
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: "16.03.git.c6fcf44"
## Describe your issue here

There is the following collision when I install my profile:

```
collision between `/nix/store/vfqb0prz2ilfksl65k1w3wyp8bsa7zxl-gvfs-1.22.2/lib/gio/modules/giomodule.cache' and `/nix/store/qykzxrzhaj9g5j9nvkcyraqnmr4fdvbp-dconf-0.24.0/lib/gio/modules/giomodule.cache'
```

there seem to be these `giomodule.cache` files created for gnome3 packages. I'm
not sure how this should be handled. Should we use similar solution as for the
`hicolor/icon-theme.cache` issue (See #10370) and delete these cache files?
### Expected result

No collision.
### Actual result

Described collision.
### Steps to reproduce

Install both `dconf` and any package that depends on `gvfs` (I believe
`gnome3.file-roller` in my case) in the same profile.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13488
