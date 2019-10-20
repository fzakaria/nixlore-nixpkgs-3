From: "marzipankaiser" <marzipankaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ricty broken because mirror 403s
Date: Sun, 20 Oct 2019 12:00:01 +0000
Message-ID: <71436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71436
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The build of package `ricty` (https://github.com/NixOS/nixpkgs/blob/69d58ee24506e2b3b5aff347ae3b0791110340ec/pkgs/data/fonts/ricty/default.nix) fails because `https://www.rs.tus.ac.jp/yyusa/ricty/ricty_generator-4.1.1.sh` returns a 403 error code (and no useful data)

**To Reproduce**
Steps to reproduce the behavior:
1. run `nix-build -A ricty` in the nixpkgs directory, on current master

**Expected behavior**
Build succeeds

**Screenshots**
```
these derivations will be built:
  /nix/store/r68cm9kxarpblfka8b2prl244w0fhfv7-ricty_generator-4.1.1.sh.drv
  /nix/store/irkcprwh5gcimrgj9yawab0rw5iri99z-ricty-4.1.1.drv
building '/nix/store/r68cm9kxarpblfka8b2prl244w0fhfv7-ricty_generator-4.1.1.sh.drv'...

trying https://www.rs.tus.ac.jp/yyusa/ricty/ricty_generator-4.1.1.sh
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
curl: (22) The requested URL returned error: 403 Forbidden
error: cannot download ricty_generator-4.1.1.sh from any mirror
builder for '/nix/store/r68cm9kxarpblfka8b2prl244w0fhfv7-ricty_generator-4.1.1.sh.drv' failed with exit code 1
cannot build derivation '/nix/store/irkcprwh5gcimrgj9yawab0rw5iri99z-ricty-4.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/irkcprwh5gcimrgj9yawab0rw5iri99z-ricty-4.1.1.drv' failed
```

**Additional context**

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.5, NixOS, 20.03.git.1739d34 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(gaisseml): `""`
 - nixpkgs: `/nix/store/hm0gbzb677vng7jmwi4m4ll9s1i4axrk-src/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- ricty
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71436
