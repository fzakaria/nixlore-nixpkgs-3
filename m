From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gobject-introspection 1.48.0 fails to build on Darwin
Date: Mon, 02 May 2016 07:31:31 +0000
Message-ID: <15153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15153
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

One of the OSX-specific patches for gobject-introspection fails to apply cleanly.
### Steps to reproduce

```
$ nix-env -iA nixpkgs.gobjectIntrospection
installing ‘gobject-introspection-1.48.0’
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/5c1qhskrp8kk8a8d7kzz4z3g7x50ax19.narinfo’ (Curl error 77)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/0nnzbl0vs21358lr4gsgbwbqjqn9f9i9.narinfo’ (Curl error 77)
these derivations will be built:
  /nix/store/zv7zshbgx2lz40n63awc8d3vma8d5ja8-gobject-introspection-1.48.0.drv
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/5c1qhskrp8kk8a8d7kzz4z3g7x50ax19.narinfo’ (Curl error 77)
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/0nnzbl0vs21358lr4gsgbwbqjqn9f9i9.narinfo’ (Curl error 77)
building path(s) ‘/nix/store/0nnzbl0vs21358lr4gsgbwbqjqn9f9i9-gobject-introspection-1.48.0-dev’, ‘/nix/store/5c1qhskrp8kk8a8d7kzz4z3g7x50ax19-gobject-introspection-1.48.0’
unpacking sources
unpacking source archive /nix/store/1n0k85m5dnrlwc91y9z0fzhnyjv1qg9b-gobject-introspection-1.48.0.tar.xz
source root is gobject-introspection-1.48.0
setting SOURCE_DATE_EPOCH to timestamp 1458685758 of file gobject-introspection-1.48.0/build/win32/vs9/gi-install.vsprops
patching sources
applying patch /nix/store/5sflxlfqc6cf4slbw36b46lj4wspcn76-absolute_shlib_path.patch
patching file giscanner/scannermain.py
Hunk #1 succeeded at 100 (offset 6 lines).
Hunk #2 succeeded at 239 (offset 6 lines).
patching file giscanner/shlibs.py
Hunk #1 succeeded at 58 (offset 5 lines).
Hunk #2 succeeded at 135 (offset 6 lines).
patching file giscanner/utils.py
Hunk #1 succeeded at 113 (offset 4 lines).
applying patch /nix/store/n2mx8ixc5xib21vwhkvl98kkl7wlp9xd-darwin-fixups.patch
patching file giscanner/ccompiler.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file giscanner/ccompiler.py.rej
builder for ‘/nix/store/zv7zshbgx2lz40n63awc8d3vma8d5ja8-gobject-introspection-1.48.0.drv’ failed with exit code 1
error: build of ‘/nix/store/zv7zshbgx2lz40n63awc8d3vma8d5ja8-gobject-introspection-1.48.0.drv’ failed
```
## Technical details
- System: Darwin Kernel Version 15.4.0 (OSX El Capitan 10.11.4)
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre82421.d27848a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15153
