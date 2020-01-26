From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix shows "nixpkgs.*" instead of "nixos.*"
Date: Sun, 26 Jan 2020 11:37:50 +0000
Message-ID: <78529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78529
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nix shows nixpkgs.* package names instead of nixos.* on NixOS.

Example:
```
$ nix search hello
...
* nixpkgs.hello (hello)
  A program that produces a familiar, friendly greeting
...
$ nix-env -iA nixpkgs.hello
error: attribute 'nixpkgs' in selection path 'nixpkgs.hello' not found
$ nix-env -iA nixos.hello
installing 'hello-2.10'
```

**To Reproduce**
1. Run NixOS
2. search for a package

**Expected behavior**
```
$ nix search hello
...
* nixos.hello (hello)
  A program that produces a familiar, friendly greeting
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78529
