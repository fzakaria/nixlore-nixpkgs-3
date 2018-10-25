From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KiCAD 5 unable to render 3D models
Date: Thu, 25 Oct 2018 04:47:31 +0000
Message-ID: <49090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49090
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to add some 3D models to my footprints, but they do not show up in the 3D viewer. I've tried a custom model as well as the ones installed with KiCAD. I don't see any messages on stdout or stderr other than:

```
/nix/store/7qgqr1qvw84r6lfbw4yv43qi0glhwhd5-python2.7-wxPython-3.0.2.0/lib/python2.7/site-packages/wx-3.0-gtk2/wx/_core.py:16629: UserWarning: wxPython/wxWidgets release number mismatch     
  warnings.warn("wxPython/wxWidgets release number mismatch")
```

### Steps to reproduce

1. `nix-env -i kicad`
2. Launch the footprint editor
3. Open a footprint that has an associated model
4. Observe that the 3D model doesn't render

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.932.09195057114"`
 - channels(alex): `"nixpkgs-18.09pre151052.4477cf04b67"`
 - nixpkgs: `/home/alex/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49090
