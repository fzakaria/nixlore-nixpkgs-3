From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: intel-ocl is broken (hardware.opengl.extraOptions = [ intel-ocl ] )
Date: Sun, 12 Nov 2017 12:37:51 +0000
Message-ID: <31557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31557
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The package intel-ocl is broken

`unpacking source archive /nix/store/8bq6xvbyhv829y7jzqj5iy9cdd8866w7-source
source root is .
error: source/intel-opencl-r5.0-63503.x86_64.rpm: signature region 62: tag number mismatch il 7 ril 5 dl 658 rdl 16

error reading header from package
/nix/store/nsgwmgp4lwy6hxi2bmn8chk3gsfdn4dz-cpio-2.12/bin/cpio: premature end of archive
builder for ‘/nix/store/f5ac6splmjm15cnxfw15shkkp19yyrj4-intel-ocl-5.0-63503.drv’ failed with exit code 2cannot build derivation ‘/nix/store/9bjnga5k06pji32
`

### Steps to reproduce

- add intel-ocl to hardware.opengl.extraPackages
- rebuild


## Technical details

* System: 18.03pre120031.7ebacd1a43 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre120031.7ebacd1a43"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31557
