From: "marcb" <marcb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ripgrep-all: Doesn't explicitly reference dependencies such as zip/unzip and tesseract
Date: Mon, 16 Dec 2019 02:18:33 +0000
Message-ID: <75735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75735
X-GitHub-Login: marcb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The package doesn't install all dependent applications for file formats that it supports searching across, so if installed on a minimal system it issues errors.

**To Reproduce**
Steps to reproduce the behavior:
1. on a minimal system: `nix-env -i ripgrep-all`
2. run `rga` to search across a directory with ZIP archives within. Will get the following error:
```
-------------------------------------------------------------------------------
adapter: zip
Error: Unsupported Zip archive: The file length is not available in the local header
-------------------------------------------------------------------------------
```

**Expected behavior**
Expectation is that `ripgrep-all` would bring in all dependent applications and not rely upon global or independent installation for it to work.

**Screenshots**
```
$ rga test .
./parse-san.zip: preprocessor command failed: '"rga-preproc" "./parse-san.zip"':
-------------------------------------------------------------------------------
adapter: zip
Error: Unsupported Zip archive: The file length is not available in the local header
-------------------------------------------------------------------------------
$
```

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 19.09.1476.72a2ced2523 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1019.c5aabb0d603, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
   - ripgrep-all
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75735
