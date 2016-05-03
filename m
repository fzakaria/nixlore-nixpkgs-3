From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fonts.enableFontDir` doesn't produce a fonts directory
Date: Tue, 03 May 2016 17:53:18 +0000
Message-ID: <15194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15194
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The documentation for `config.fonts.enableFontDir` states that setting the option to `true` should cause a directory of fonts to be generated.  However, this option is set on my system, but the system does not have a fonts directory:
```
[twey@othala:~]$ nixos-option fonts.enableFontDir
Value:
true

Default:
false

Description:

Whether to create a directory with links to all fonts in
<filename>/run/current-system/sw/share/X11-fonts</filename>.

Declared by:
  "/nix/store/yyswmfq27dmh2w9y92s01zzd34r67nsg-nixos-16.09pre82105.7465bcd/nixos/nixpkgs/nixos/modules/config/fonts/fontdir.nix"

Defined by:
  "/etc/nixos/fonts.nix"


[twey@othala:~]$ ls /run/current-system/sw/share/X11-fonts
ls: cannot access '/run/current-system/sw/share/X11-fonts': No such file or directory
```
### Steps to reproduce
- Enable `fonts.enableFontDir` in `config.nix`.
- Rebuild system.
- Observe lack of directory.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  [twey@othala:~]$ nixos-version
  16.09pre82105.7465bcd (Flounder)
- Nix version: (run `nix-env --version`)
  [twey@othala:~]$ nix-env --version
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  [twey@othala:~]$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
  "16.09pre82105.7465bcd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15194
