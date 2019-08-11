From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disable cursor theme?
Date: Sun, 11 Aug 2019 12:14:59 +0000
Message-ID: <66477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66477
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I use `gnome3.adwaita-icon-theme`, but I need only icons, not cursor theme from it. What would be correct solution to disable cursor theme? Currently I just override package derivation, but that takes time to build package on system upgrade
```nix
  adwaita-icon-theme = pkgs.gnome3.adwaita-icon-theme.overrideAttrs (oldAttrs: rec {
    postInstall = ''
      ${oldAttrs.postInstall}
      rm -rf "$out/share/icons/Adwaita/cursors"
    '';
  });
```

### Steps to reproduce



## Technical details

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66477
