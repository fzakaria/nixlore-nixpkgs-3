From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fenics fails to install on current unstable as of Dec 18 2019
Date: Wed, 18 Dec 2019 18:58:48 +0000
Message-ID: <75886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75886
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`fenics` fails to install with this error message:
```
builder for '/nix/store/6zyraw3jpd9aba418m419hf02bbcyp6d-python3.7-fiat-2017.1.0.drv' failed with exit code 127; last 10 log lines:
  /build/fiat-2017.1.0
  Finished executing pipInstallPhase
  post-installation fixup
  shrinking RPATHs of ELF executables and libraries in /nix/store/1i6adsv9cpwsis6zg9blkpdnk7fdymkz-python3.7-fiat-2017.1.0
  strip is /nix/store/a9ms1pkj00sgssxqr2cvryv3h5fki4an-binutils-2.31.1/bin/strip
  stripping (with command strip and flags -S) in /nix/store/1i6adsv9cpwsis6zg9blkpdnk7fdymkz-python3.7-fiat-2017.1.0/lib 
  patching script interpreter paths in /nix/store/1i6adsv9cpwsis6zg9blkpdnk7fdymkz-python3.7-fiat-2017.1.0
  checking for references to /build/ in /nix/store/1i6adsv9cpwsis6zg9blkpdnk7fdymkz-python3.7-fiat-2017.1.0...
  running install tests
  /nix/store/whpnlfj79vd8p175rp1bwg0x7wz5lmj1-stdenv-linux/setup: line 1299: py.test: command not found
```

**To Reproduce**
Run `nix-build` with `allowUnsupportedSystem = true`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75886
