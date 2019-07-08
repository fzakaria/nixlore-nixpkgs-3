From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pydot_ng tests fail
Date: Mon, 08 Jul 2019 21:33:56 +0000
Message-ID: <64461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64461
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
pydot_ng cannot be built as the tests fail.

Broken on hydra too: https://hydra.nixos.org/job/nixos/release-19.03/nixpkgs.python37Packages.pydot_ng.x86_64-linux/all

### Steps to reproduce
```
$ nix-build -E 'with import <nixpkgs> {}; python37.withPackages (p: [p.pydot_ng])'
...
running install tests
mkdir: cannot create directory ‘test/my_tests’: File exists
...
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-54-generic, Ubuntu, 18.04.2 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(charlie): `"nixpkgs-19.09pre182571.e829aeefa35"`
 - nixpkgs: `/home/charlie/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64461
