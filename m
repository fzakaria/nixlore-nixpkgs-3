From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QT Webengine fails to compile on MacOS
Date: Tue, 05 May 2020 14:37:09 +0000
Message-ID: <86949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86949
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Bug Description

The `qtwebengine` component of the `qt5Full` derivation fails to compile on MacOS.
But in two ways, and I can't tell what causes one or the other to trigger.

#### 1st Way
```
/nix/store/4p3bds5cknzwg72np1rzyn3jq0962z84-bash-4.4-p23/bin/bash:
  ../../../../../../../nix/store/1ngwf6wvh9hf1vz3h2h5znqi90fa86q1-clang-wrapper-7.1.0/bin/clang++:
  No such file or directory
```
On command: https://gist.github.com/jakubgs/7e2dceb9f3a9d454cec2d9affd662107

#### 2nd Way
```
/bin/sh: ../../../../../../../nix/store/1ngwf6wvh9hf1vz3h2h5znqi90fa86q1-clang-wrapper-7.1.0/bin/clang:
  /nix/store/4p3bds5cknzwg72np1rzyn3jq0962z84-bash-4.4-p23/bin/bash:
  bad interpreter: No such file or directory
```
On command: https://gist.github.com/jakubgs/e6d02a8277cabd283c36457d59055b86

### Steps to Reproduce

1. Use the `unstable` channel
2. Run `nix-env -iA nixpkgs.qt5.qtwebengine`
3. See compilation failure

### Expected behavior
Compiles.

### Notify maintainers
@matthewbauer 

### Metadata
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.4.0, macOS 10.15.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.4`
 - channels(jenkins): `"nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/Users/jenkins/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86949
