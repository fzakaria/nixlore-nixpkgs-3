From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mopidy-iris depends on pylast-3.0.0 now, which does not support python2.7 anymore
Date: Wed, 06 Mar 2019 10:07:11 +0000
Message-ID: <56940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56940
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

mopidy-iris depends on pylast, pylast 3.0.0 does not support python 2.7 anymore.
```
building the system configuration...
these derivations will be built:
  /nix/store/va42a3jfpjy2vjba2yvj1l5sahqxq0qv-python2.7-pylast-3.0.0.drv
  /nix/store/alnc43b70mpvjrkmb2zamd0h4ril6kga-Mopidy-Iris-3.32.5.drv
  /nix/store/rqpwv5x1372hmrq8pqx6nr3as8x3vc85-mopidy-with-extensions-2.2.2.drv
  /nix/store/3jfhqw87548hdx9r457ffm5hsz6j9n1c-unit-mopidy.service.drv
  /nix/store/abdwasan8033h4m1896hwb6gwz3kxkc1-unit-mopidy-scan.service.drv
  /nix/store/8yvjvch4yhi4p7s1w8b699ywf3ndflqx-system-units.drv
  /nix/store/fb88xp7w1ajv26rc58m4d0nik4298nwb-etc.drv
  /nix/store/944bqvs1ayzwgsqyrlnzl00a965jn1vn-nixos-system-sam-19.09pre171786.34aa254f9eb.drv
building '/nix/store/va42a3jfpjy2vjba2yvj1l5sahqxq0qv-python2.7-pylast-3.0.0.drv' on 'ssh://bob@10.10.50.15'...
Warning: Permanently added '10.10.50.15' (ED25519) to the list of known hosts.
unpacking sources
unpacking source archive /nix/store/xim57p0gxhmq2x9anji51sxprk0bszi8-pylast-3.0.0.tar.gz
source root is pylast-3.0.0
setting SOURCE_DATE_EPOCH to timestamp 1546356363 of file pylast-3.0.0/setup.cfg
patching sources
configuring
building
pylast 3.0 and above are no longer compatible with Python 2.

This is pylast 3.0.0 and you are using Python 2.7.15.
Make sure you have pip >= 9.0 and setuptools >= 24.2 and retry:

 $ pip install --upgrade pip setuptools

Other choices:

- Upgrade to Python 3.

- Install an older version of pylast:

$ pip install 'pylast<3.0'

For more information:

https://github.com/pylast/pylast/issues/265
```
### Steps to reproduce

Add the following to your `configuration.nix`:
```nix
  services.mopidy = {
    enable = true;
    extensionPackages = with pkgs; [
      mopidy-iris
    ];
  };
```
and `nixos-rebuild test`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 19.09pre171786.34aa254f9eb (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre171786.34aa254f9eb"`
 - channels(eeva): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56940
