From: "ibor" <ibor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.XML cannot find xml2-config
Date: Wed, 02 Nov 2016 19:11:10 +0000
Message-ID: <20105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20105
X-GitHub-Login: ibor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

 rPackages.XML cannot find xml2-config during compilation

**Notes:** 
- xml2-config is part of libxml2
- packagesWithNativeBuildInputs contains "XML = [ pkgs.libtool pkgs.libxml2.dev pkgs.xmlsec pkgs.libxslt ]"
- see https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/default.nix

### Steps to reproduce

$ nix-shell -p rPackages.XML

[...]
checking for pkg-config... /nix/store/jklxb0jl7jchv79gkm49bhd9n6zh1a2i-pkg-config-0.29/bin/pkg-config
checking for xml2-config... no
Cannot find xml2-config
ERROR: configuration failed for package 'XML'
removing '/nix/store/gqff0m40s9466y4m4vdyypi2bilnf9p9-r-XML-3.98-1.4/library/XML'
builder for ‘/nix/store/cdgrcrfv7445m4hspvvfwh7mnr0d0bxr-r-XML-3.98-1.4.drv’ failed with exit code 1
error: build of ‘/nix/store/cdgrcrfv7445m4hspvvfwh7mnr0d0bxr-r-XML-3.98-1.4.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies

## Technical details

* System: 16.09.901.9902430 (Flounder)
* Nix version: 1.11.4
* Nixpkgs version: "16.09.901.9902430"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20105
