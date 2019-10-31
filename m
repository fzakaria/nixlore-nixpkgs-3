From: "akshaymankar" <akshaymankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `passAsFile` doesn't work in VMs
Date: Thu, 31 Oct 2019 10:39:31 +0000
Message-ID: <72358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72358
X-GitHub-Login: akshaymankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`passAsFile` doesn't work in VMs (I tried on a Google Cloud VM running Debian Buster). This causes `writeTextFile` and all the dependent commands to write empty files without even throwing an error.

**To Reproduce**
Here is a minimal example which produces an empty file:

Given `fail.nix` has
```nix
{ fail = (import <nixpkgs> {}).writeText "emptyOnVMs" "Text I want in the file" ;}
```
```bash
nix-build -A fail fail.nix
```
This will create an empty file `/nix/store/<digest>-emptyOnVMs` on

**Expected behavior**
Creates a file called `/nix/store/<digest>-emptyOnVMs` with `Text I want in the file`

**Additional context**

The example works as expected in osx (running on a laptop, not vm).

If I edit [trivial-builders.nix](https://github.com/NixOS/nixpkgs/blob/cda4a36eda3668858a39b8754db798520fba402c/pkgs/build-support/trivial-builders.nix) to remove `passAsFile`, the problem gets resolved

This issue is possibly a duplicate of #16742, but the suggested workaround doesn't work for me.

**Metadata**
```
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-6-cloud-amd64, Debian GNU/Linux, 10 (buster)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(axeman): `"nixpkgs-20.03pre197736.91d5b3f07d2"`
 - nixpkgs: `/home/axeman/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72358
