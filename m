From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: esptool's espefuse.py doesn't work
Date: Thu, 19 Mar 2020 21:52:56 +0000
Message-ID: <82965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82965
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
+ Install esptool
+ run `espefuse.py`
```
Traceback (most recent call last):
  File "/nix/store/d82aizmfkk3g2ymv5nyirsqvvf62w7lh-esptool-2.7/bin/.espefuse.py-wrapped", line 27, in <module>
    import esptool
  File "/nix/store/d82aizmfkk3g2ymv5nyirsqvvf62w7lh-esptool-2.7/bin/esptool.py", line 2
    export PATH='/nix/store/fara2bdicvvi0p8bmrgcz6s8d6yicijc-python3-3.7.6/bin:/nix/store/d82aizmfkk3g2ymv5nyirsqvvf62w7lh-esptool-2.7/bin:/nix/store/qkn0xsrkx4dwd98rbb1rgh1cp4jhfmwm-python3.7-pyserial-3.4/bin'${PATH:+':'}$PATH
              ^
SyntaxError: invalid syntax
````
Looks like `espefuse.py` tries to source the `esptool.py` wrapper script.

**Expected behavior**

The usage of the tool gets shown

**Additional context**
Looks like somebody did not the "all executables in /bin work" test

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.9, NixOS, 20.09pre216896.0729b8c55e0 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.03beta591.99a3d7a86fc"`
 - channels(wucke13): `"nixos-unstable-20.09pre215947.82b54d49066"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82965
