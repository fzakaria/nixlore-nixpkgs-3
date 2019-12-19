From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule appears to fail to find a mod file, even when the go build/go install/go mod download works
Date: Thu, 19 Dec 2019 08:12:34 +0000
Message-ID: <75926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75926
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm using the latest Nixos Unstable revision: `d942688fc137169b577e7bf0c09e01a2ac919b73`.

My go project located here: https://github.com/MatrixAI/Golang-Demo. Is just a basic Go project that brings in 1 dependency:

```
require github.com/pelletier/go-toml v1.6.0
```

It then has a number of subpackages, and a `main.go` that just outputs some hello world outputs and calculations.

Using go 1.13, I'm able to run `go build`, `go install`, `go mod tidy`, `go mod download` perfectly.

However if I try to use `goBuildModule` to build, I end up with:

```
these derivations will be built:
  /nix/store/93ldirdj463bmpvj6aq0lc169mi6n849-golang-demo-0.0.1.drv
building '/nix/store/93ldirdj463bmpvj6aq0lc169mi6n849-golang-demo-0.0.1.drv'...
unpacking sources
unpacking source archive /nix/store/hnzl2wdcbyljzrr97nkd19bj022zxnla-Golang-Demo
source root is Golang-Demo
patching sources
configuring
building
Building subPackage .
go: github.com/pelletier/go-toml@v1.6.0: reading file:///nix/store/icppvv4fnn8w72gwhi3mb9b9fm6n7pzz-golang-demo-0.0.1-go-modules/github.com/pelletier/go-toml/@v/v1.6.0.mod: Not Found
builder for '/nix/store/93ldirdj463bmpvj6aq0lc169mi6n849-golang-demo-0.0.1.drv' failed with exit code 1
error: build of '/nix/store/93ldirdj463bmpvj6aq0lc169mi6n849-golang-demo-0.0.1.drv' failed
```

I tried with other version of go-toml, but the same problem occurs.

**To Reproduce**

1. `git clone https://github.com/MatrixAI/Golang-Demo.git`
2. `cd Golang-Demo`
3. `nix-build ./release.nix --attr application`

**Expected behavior**

It should just build `result` symlink with `bin/Golang-Demo`.

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, Formbay ML 2 A, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75926
