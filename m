From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mesos is broken
Date: Sun, 26 Jan 2020 15:02:48 +0000
Message-ID: <78557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78557
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On current master (), `pkgs.mesos` is broken

**To Reproduce**
Steps to reproduce the behavior:

```bash
$ nix-build -A pkgs.mesos
these derivations will be built:
  /nix/store/nyqrb94vdl8zvhhfcjwhpay06l6g1pb6-mesos-1.4.1.drv
building '/nix/store/nyqrb94vdl8zvhhfcjwhpay06l6g1pb6-mesos-1.4.1.drv'...
# ...
checking google/protobuf/message.h usability... yes
checking google/protobuf/message.h presence... yes
checking for google/protobuf/message.h... yes
checking for /nix/store/17sj1baw89qa0d3324fx6am5jwq90cqg-mesos-maven-deps/com/google/protobuf/protobuf-java/3.3.0/protobuf-java-3.3.0.jar... yes
checking for protoc... protoc
checking python2 module: google.protobuf... no
configure: error: failed to find required module google.protobuf
builder for '/nix/store/nyqrb94vdl8zvhhfcjwhpay06l6g1pb6-mesos-1.4.1.drv' failed with exit code 1
error: build of '/nix/store/nyqrb94vdl8zvhhfcjwhpay06l6g1pb6-mesos-1.4.1.drv' failed
```

**Expected behavior**

the package should build

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.1, NixOS, 19.09.1687.c5d5561f772 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(tfc): `"home-manager-19.09, nur-pkgs"`
 - channels(flo): `"home-manager-19.09"`
 - channels(root): `"nixos-19.09.1687.c5d5561f772, nixos-unstable-20.03pre203904.bb1013511e1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

cc @cstrahan @kevincox @offlinehacker @rushmorem

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78557
