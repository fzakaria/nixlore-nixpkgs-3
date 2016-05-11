From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive-new tikz packages fail to build
Date: Wed, 11 May 2016 07:36:42 +0000
Message-ID: <15381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15381
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The tikz-\* family of packages in texlive-new fails to build because the hashes of the existing archives changed.

@vcunat
### Steps to reproduce

Add this to you systemPackages:
(pkgs.texlive.combine { inherit (texlive) scheme-basic moderncv etoolbox xcolor cm-super ec l3packages l3kernel microtype babel-german tikz-qtree; })
Try to install.

Error is:
output path ‘/nix/store/18f25dwj59hi8x3gw69gqwbfp8fpwj74-tikz-qtree.tar.xz’ has md5 hash ‘9f96fbc60291500af9c9116202245e7d’ when ‘1329ed27a685ab643f6f10c04dedfbfb’ was expected
## Technical details
- System: (NixOS: 16.09pre82105.7465bcd (Flounder))
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre82105.7465bcd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15381
