From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-trezor broken by non-propagated mnemonic dependency
Date: Thu, 26 Oct 2017 15:38:05 +0000
Message-ID: <30831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30831
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
trezorctl can't find mnemonic package and fails to launch. `pkgs/development/python-modules/trezor/default.nix` has:
```
buildInputs = [ ecdsa mnemonic ];
```
but
```
grep "sys.argv[0] =" /nix/store/nq0la9k69xka1ybysc72i5iba01641s9-python2.7-trezor-0.7.16/bin/.trezorctl-wrapped  \
  | grep mnemonic \
  | wc
      0       0       0
```
shows that mnemonic isn't added to the sitepackages. Manually setting PYTHONPATH to include mnemonic and its pbkdf2 dep. fixes it:
```
$ export PYTHONPATH=/nix/store/qvvyr2g73x6qb2g8cmlzbagwdd60ggf4-python2.7-mnemonic-0.17/lib/python2.7/site-packages/mnemonic:/nix/store/hc2aff9p7bb501p5ffkpg0kswbwra9l7-python2.7-pbkdf2-1.3/lib/python2.7/site-packages 
$ trezorctl list
[...]
$ 
```
I don't know how to make the generator for ".trezorctl-wrapped" include additional packages.

### Steps to reproduce
```
nix-env -iA nixos.python27Packages.trezor
trezorctl
Traceback (most recent call last):
  File "/nix/store/nq0la9k69xka1ybysc72i5iba01641s9-python2.7-trezor-0.7.16/bin/.trezorctl-wrapped", line 33, in <module>
    from trezorlib.client import TrezorClient, TrezorClientDebug, CallException
  File "/nix/store/nq0la9k69xka1ybysc72i5iba01641s9-python2.7-trezor-0.7.16/lib/python2.7/site-packages/trezorlib/client.py", line 31, in <module>
    from mnemonic import Mnemonic
ImportError: No module named mnemonic
```
## Technical details
* System: 17.09.1756.c99239bca0 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1864.91375ce951
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30831
