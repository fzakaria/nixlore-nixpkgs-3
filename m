From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rambox fails to build
Date: Mon, 14 Jan 2019 01:26:15 +0000
Message-ID: <53917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53917
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Rambox fails to build through `nix-env`.  This might be related to me switching the channels from stable to unstable through `sudo nix-channel`.

### Steps to reproduce
1. Run `nix-env -i rambox` (with unfree packages enabled)
2. A dependency fails to build due to hash mismatch.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.91, NixOS, 18.09.1834.9d608a6f592 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre166308.626233eee6e, nixpkgs-19.03pre165281.7d864c6bd63"`
 - channels(siraben): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


## Log
[siraben@nixos:~]$ nix-env -i rambox
warning: there are multiple derivations named 'rambox-0.6.3'; using the first one
installing 'rambox-0.6.3'
these derivations will be built:
  /nix/store/13wmg1wrnh3ga3sd0zqw0qzddlw6qzdp-sencha-bare-6.6.0.13.drv
  /nix/store/63q0n3d0xxm57qci97d02pg839z3i9s0-sencha-6.6.0.13.drv
  /nix/store/scw1kcpqlah20barhvhpqpc2f1yqgwwb-node_modules.drv
  /nix/store/g3kvjnqr6ki8czimyzw63sya85avc3zr-rambox-bare-0.6.3.drv
  /nix/store/3bqyhrxwzlj1976dk8yq60cg1kaikjfd-Rambox.desktop.drv
  /nix/store/ab5g921z41y07g2zk1y51p3i2d2bvdns-rambox-0.6.3.drv
building '/nix/store/scw1kcpqlah20barhvhpqpc2f1yqgwwb-node_modules.drv'...
building '/nix/store/13wmg1wrnh3ga3sd0zqw0qzddlw6qzdp-sencha-bare-6.6.0.13.drv'...
unpacking sources
unpacking source archive /nix/store/3jq720ymwfnjspc28a43p9mr2q1294ks-SenchaCmd-6.6.0.13-linux-amd64.sh.zip
npm WARN using --force I sure hope you know what you are doing.
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1528368918 of file ./SenchaCmd-6.6.0.13-linux-amd64.sh
patching sources
configuring
building
no Makefile, doing nothing
installing
Starting Installer ...
Fontconfig error: Cannot load default config file
The installation directory has been set to /nix/store/5cv60s9a574ng4fixkjqv0kdb698gkif-sencha-bare-6.6.0.13.
Extracting files ...
Finishing installation ...
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5cv60s9a574ng4fixkjqv0kdb698gkif-sencha-bare-6.6.0.13
shrinking /nix/store/5cv60s9a574ng4fixkjqv0kdb698gkif-sencha-bare-6.6.0.13/bin/linux-x64/node/node
shrinking /nix/store/5cv60s9a574ng4fixkjqv0kdb698gkif-sencha-bare-6.6.0.13/bin/linux-x64/vcdiff/vcdiff
shrinking /nix/store/5cv60s9a574ng4fixkjqv0kdb698gkif-sencha-bare-6.6.0.13/bin/linux-x64/phantomjs/phantomjs
strip is /nix/store/3xwc1ip20b0p68sxqbjjll0va4pv5hbv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5cv60s9a574ng4fixkjqv0kdb698gkif-sencha-bare-6.6.0.13/lib  /nix/store/5cv60s9a574ng4fixkjqv0kdb698gkif-sencha-bare-6.6.0.13/bin
patching script interpreter paths in /nix/store/5cv60s9a574ng4fixkjqv0kdb698gkif-sencha-bare-6.6.0.13
/nix/store/5cv60s9a574ng4fixkjqv0kdb698gkif-sencha-bare-6.6.0.13/sencha: interpreter directive changed from "/bin/sh" to "/nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/5cv60s9a574ng4fixkjqv0kdb698gkif-sencha-bare-6.6.0.13...
added 157 packages from 136 contributors and audited 2672 packages in 7.267s
found 2 vulnerabilities (1 low, 1 high)
  run `npm audit fix` to fix them, or `npm audit` for details
building '/nix/store/63q0n3d0xxm57qci97d02pg839z3i9s0-sencha-6.6.0.13.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/60vbgl35xkz9i0mqdadab2f1bs8a2ppq-sencha-6.6.0.13
strip is /nix/store/3xwc1ip20b0p68sxqbjjll0va4pv5hbv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/60vbgl35xkz9i0mqdadab2f1bs8a2ppq-sencha-6.6.0.13/bin
patching script interpreter paths in /nix/store/60vbgl35xkz9i0mqdadab2f1bs8a2ppq-sencha-6.6.0.13
checking for references to /build/ in /nix/store/60vbgl35xkz9i0mqdadab2f1bs8a2ppq-sencha-6.6.0.13...
fixed-output derivation produced path '/nix/store/46dbc3x4rdhfs888239r31djg39w303d-node_modules' with sha256 hash '03h1kfiaflwbrvcd8v0bsymn7n2dxi3yj4pxkwcigqg4jgcf56k6' instead of the expected hash '1m883gjxcihnik88fyj54f4z4m786pwl3a90k151v9bnbslf3k6i'
cannot build derivation '/nix/store/g3kvjnqr6ki8czimyzw63sya85avc3zr-rambox-bare-0.6.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ab5g921z41y07g2zk1y51p3i2d2bvdns-rambox-0.6.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ab5g921z41y07g2zk1y51p3i2d2bvdns-rambox-0.6.3.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53917
