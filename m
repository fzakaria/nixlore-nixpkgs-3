From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs symbol lookup error
Date: Tue, 30 Aug 2016 22:19:33 +0000
Message-ID: <18134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18134
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When starting `emacs`, I get the following error:
```
$ emacs
emacs: symbol lookup error: /run/opengl-driver/lib/libEGL.so.1: undefined symbol: wl_proxy_marshal_constructor_versioned
```
Same thing happens with `-nw`.
### Steps to reproduce
1. Install emacs
2. Try to start it
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) `16.09.git.66726ac (Flounder)`
- Nix version: (run `nix-env --version`) `nix-env (Nix) 1.11.3`
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) `"16.09.git.66726ac"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18134
