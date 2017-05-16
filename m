From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk+ 2 doesn't recognize default themes
Date: Tue, 16 May 2017 20:30:30 +0000
Message-ID: <25838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25838
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

gtk+ 2 comes with a few default themes ("Default", "Raleigh", and "Emacs"), but by default gtk apps don't seem to be able to pick them up.

### Steps to reproduce

1. Install `chromium` (through /etc/nixos/configuration.nix)
2. `echo 'gtk-key-theme-name="Emacs"' >> ~/.gtkrc-2.0`
3. Launch chromium
4. Try using Emacs keybindings (for instance, C-a in the search bar)

Expected: Uses Emacs keybindings
Actual: Uses default keybindings

(I was able to work around the issue by copying from the nix store for gtk to ~/.themes.)

## Technical details

* System: NixOS `17.03.1152.22da5d0246 (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.8`
* Nixpkgs version: `"17.03.1152.22da5d0246"`
* Sandboxing enabled: `build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25838
