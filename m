From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openldap binaries fail due to missing .so file on nixos-unstable
Date: Mon, 23 May 2016 14:11:45 +0000
Message-ID: <15643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15643
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce
```
$ ldapsearch -V
ldapsearch: error while loading shared libraries: libldap-2.4.so.2: cannot open shared object file: No such file or directory
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09.git.25fbac5 (Flounder)
- Nix version: (run `nix-env --version`)
  nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre83955.cc41cb3"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15643
