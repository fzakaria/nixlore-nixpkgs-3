From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zathura packages are organized confusingly
Date: Wed, 17 Aug 2016 00:52:04 +0000
Message-ID: <17787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17787
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With the following in my `configuration.nix`:
``` nix
  environment.systemPackages = with pkgs; [
    zathura
    zathuraCollection.zathura_core
    zathuraCollection.zathura_pdf_poppler
  ];
```
When I launch zathura:
``` bash
 zathura my-doc.pdf
```
I get the following error:
```
error: could not open plugin directory: /nix/store/2kr6n75x8yxqvnfgf75jr1z0lrzzp6y0-zathura-core-0.3.6/lib/zathura
error: Unknown file type: 'application/pdf'
```
And indeed, that directory doesn't exist:
```
/etc/nixpkgs > ls /nix/store/2kr6n75x8yxqvnfgf75jr1z0lrzzp6y0-zathura-core-0.3.6/lib 
pkgconfig
/etc/nixpkgs > ls /nix/store/2kr6n75x8yxqvnfgf75jr1z0lrzzp6y0-zathura-core-0.3.6/lib/pkgconfig
zathura.pc
```
However, when I install `zathura` with
```
nix-env -i zathura
```
everything works as expected.
### Steps to reproduce

Install zathura with above config, try to open a PDF
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
16.09.git.5a501bd (Flounder)
```
- Nix version: (run `nix-env --version`)
```
nix-env (Nix) 1.11.2
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
"16.09.git.5a501bd"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17787
