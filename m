From: "amahoneyLIT" <amahoneyLIT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nomachine-client hash mismatch
Date: Wed, 19 Feb 2020 23:36:39 +0000
Message-ID: <80577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80577
X-GitHub-Login: amahoneyLIT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Installing nomachine-client fails

**To Reproduce**
Steps to reproduce the behavior:
1. add `nomachine-client` to environment.systemPackages
2. `nixos-rebuild switch`

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/0w4gskzgbc0va9ajjx8f5816nq9zc7l5-nomachine_6.8.1_1_x86_64.tar.gz.drv
  /nix/store/814l72c37xgy0ff0ciix1dvjabkras8f-nomachine-client-6.8.1.drv
  /nix/store/ra5ydakg0q50550gxlnk34rsic72mb6n-system-path.drv
  /nix/store/z5f0igpj443qmwjw2k02qz1q4bwx2mzd-dbus-1.drv
  /nix/store/r5davzfif2p978idd4q4l6rnxjags7h0-unit-dbus.service.drv
  /nix/store/2w5k6l24qifym6zlbq0q3ml5xgkdvc94-user-units.drv
  /nix/store/2p6bm4nnh7vfrsfv97s08q0mj78kyzrn-unit-polkit.service.drv
  /nix/store/94087x3fga7pnm0s1xc82021vqfb7j8c-unit-systemd-fsck-.service.drv
  /nix/store/f9x61973h0v7rxn0yxwdsdrc275sd0zq-unit-dbus.service.drv
  /nix/store/70jnqik27vcipb28fdwi57gbp3kw3kv7-system-units.drv
  /nix/store/kzbvzjw989cmmiqi6annz8v74zziag2a-etc.drv
  /nix/store/1awc15mzbdsax3kjd6ff2bc9c1r2kzq0-nixos-system-nixos-20.03pre209840.a65f338ccbd.drv
building '/nix/store/0w4gskzgbc0va9ajjx8f5816nq9zc7l5-nomachine_6.8.1_1_x86_64.tar.gz.drv'...

trying https://download.nomachine.com/download/6.8/Linux/nomachine_6.8.1_1_x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   261  100   261    0     0    269      0 --:--:-- --:--:-- --:--:--   269
100  108k    0  108k    0     0  38211      0 --:--:--  0:00:02 --:--:-- 76370
100  126k    0  126k    0     0  27215      0 --:--:--  0:00:04 --:--:--  148k
hash mismatch in fixed-output derivation '/nix/store/b0jdnjhcjb3liisxrhrgkpfzvxza9v4z-nomachine_6.8.1_1_x86_64.tar.gz':
  wanted: sha256:07330sxqjmzdn8kwxn9r49j28lsbp7mmrsxcyl8r32c3g355wskl
  got:    sha256:086i6pcz4prgcjlkh5s8s9587d2c76g6jg1dl5nddp8l51qmf0s2
cannot build derivation '/nix/store/814l72c37xgy0ff0ciix1dvjabkras8f-nomachine-client-6.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ra5ydakg0q50550gxlnk34rsic72mb6n-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1awc15mzbdsax3kjd6ff2bc9c1r2kzq0-nixos-system-nixos-20.03pre209840.a65f338ccbd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1awc15mzbdsax3kjd6ff2bc9c1r2kzq0-nixos-system-nixos-20.03pre209840.a65f338ccbd.drv' failed

```

**Expected behavior**
It should build the derivation

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.97, NixOS, 20.03pre209840.a65f338ccbd (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre209840.a65f338ccbd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80577
