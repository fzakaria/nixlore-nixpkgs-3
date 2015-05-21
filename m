From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix gnome3.libgit2-glib build.
Date: Thu, 21 May 2015 18:43:47 +0000
Message-ID: <7928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7928
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libgit2-glib build currently fails with:

```
theba :: ~/nixpkgs ‹master› » nix-build . -A gnome3.libgit2-glib                     
these derivations will be built:
  /nix/store/p27j6wkyfi8r02h1k1s5anb928s2cjjx-libgit2-glib-0.0.24.drv
building path(s) ‘/nix/store/g07gdf12qcirpb2m7bs8m8917w7x0rb8-libgit2-glib-0.0.24’
unpacking sources
unpacking source archive /nix/store/nnxrwfddfrln6dnzxp1fh6qfx9wz57id-libgit2-glib-0.0.24.tar.xz
source root is libgit2-glib-0.0.24
patching sources
configuring
fixing libtool script ./ltmain.sh
grep: sh: No such file or directory
grep: ./autogen.sh: No such file or directory
grep: sh: No such file or directory
grep: ./autogen.sh: No such file or directory
configure flags: --prefix=/nix/store/g07gdf12qcirpb2m7bs8m8917w7x0rb8-libgit2-glib-0.0.24  
sh: ./autogen.sh: No such file or directory
builder for ‘/nix/store/p27j6wkyfi8r02h1k1s5anb928s2cjjx-libgit2-glib-0.0.24.drv’ failed with exit code 127
error: build of ‘/nix/store/p27j6wkyfi8r02h1k1s5anb928s2cjjx-libgit2-glib-0.0.24.drv’ failed
```

Apparently, the upstream tarball doesn't contain `autogen.sh`; this PR removes the reference to `autogen.sh` and uses the default `configure` instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7928
base-commit: a65bba1e2796dffcea4621388b05f21897b69155
