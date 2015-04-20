From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkIf is broken, modules get unexpected arguments
Date: Mon, 20 Apr 2015 17:10:04 +0000
Message-ID: <7488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7488
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

05e8a48fb4af4c20134362c77ba6c5b4c6e49268 broke `mkIf` for me. Correct me if I happen to use it wrong. I have something like the following in my `configuration.nix`

```
  packageOverrides = mkIf (!graphical) (pkgs: {
    # allow some
    xorg = { inherit (pkgs.xorg)
      imake
      mkfontscale mkfontdir bdftopcf
      fontbhttf fontbh100dpi
      fontbhlucidatypewriter75dpi fontbhlucidatypewriter100dpi
      fontcursormisc fontmiscmisc;
    };

    # disallow the rest
    xlibsWrapper = {};
    gtk2 = null;
    gtk3 = null;
    qt3 = null;
    qt4 = null;
    qt48 = null;
    qt5 = null;
    qt54 = null;
  });
```

and after that patch the `mkIf` breaks with

```
error: while evaluating the attribute ‘config.system.build.toplevel’ at ...
.....
attribute ‘_module.args.pkgs’ missing, at "nixpkgs/lib/modules.nix":138:17
```

That patch also introduced `_module` thingies to all the submodules, which is an unexpected development.

/cc @nbp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7488
