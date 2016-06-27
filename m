From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: util-linux `look` searches for `/usr/share/dict/words` which does not exist
Date: Mon, 27 Jun 2016 05:58:19 +0000
Message-ID: <16545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16545
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The look program should look up words in the system dictionary, which either should be present at /usr/share/dict/words or another location.
### Steps to reproduce
```
$ look help
look: /usr/share/dict/words: No such file or directory
zsh: exit 1     look help
```
## Technical details
- System:

$ nixos-version
16.03.909.f199be0 (Emu)
- Nix version:

$ nix-env --version
nix-env (Nix) 1.11.2
- Nixpkgs version:

$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.03.909.f199be0"

$ nix-instantiate --eval ~/Development/nixpkgs -A lib.nixpkgsVersion
"16.09pre-git"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16545
