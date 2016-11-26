From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `haskellPackages.gi-webkit2` doesn't build due to wrong javascriptcore dependency
Date: Sat, 26 Nov 2016 18:56:48 +0000
Message-ID: <20739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20739
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskellPackages.gi-webkit2` doesn't build.

### Steps to reproduce

`nix-shell haskellPackages.gi-webkit2`

## Technical details

Current gi-webkit2 is looking for  `gi-javascriptcore` v4, so the correct dependencies would be: 

```
    gi-webkit2-fixed = haskell.lib.overrideCabal gi-webkit2 (drv:
      {
        libraryHaskellDepends = [
          base bytestring containers gi-atk gi-cairo gi-gdk gi-gio gi-glib
          gi-gobject gi-gtk gi-javascriptcore_4_0_6 gi-soup haskell-gi-base text
          transformers
       ];
      });
```

I'm filing an issue instead of a PR because I'm not super sure where these fixes go now. Will prepare branch if you're OK with putting this in configuration-common.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20739
