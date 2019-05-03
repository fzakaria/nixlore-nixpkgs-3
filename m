From: "Dema" <Dema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pygame-1.9.5 fails to build due to changed build scripts
Date: Fri, 03 May 2019 20:24:10 +0000
Message-ID: <60893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60893
X-GitHub-Login: Dema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Build scripts were moved to buildconfig folder and have some changes in place where buildInputs were being injected


### Steps to reproduce
`nix-build -A python37Packages.pygame` fails with

```
these derivations will be built:
  /nix/store/xny15b2frkdghxjvb9kk8frm7c8wnpqk-python3.7-pygame-1.9.5.drv
building '/nix/store/xny15b2frkdghxjvb9kk8frm7c8wnpqk-python3.7-pygame-1.9.5.drv'...
unpacking sources
unpacking source archive /nix/store/dk9gngvrm20b0hylkr4bvbr8c8ikrxf4-pygame-1.9.5.tar.gz
source root is pygame-1.9.5
setting SOURCE_DATE_EPOCH to timestamp 1554025714 of file pygame-1.9.5/src_py/version.py
patching sources
configuring
sed: can't read config_unix.py: No such file or directory
builder for '/nix/store/xny15b2frkdghxjvb9kk8frm7c8wnpqk-python3.7-pygame-1.9.5.drv' failed with exit code 2
error: build of '/nix/store/xny15b2frkdghxjvb9kk8frm7c8wnpqk-python3.7-pygame-1.9.5.drv' failed
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 19.09pre177651.aeb464dfd37 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(dema): `"home-manager, nixpkgs-19.09pre177683.5d09420337f"`
 - channels(root): `"nixos-19.09pre178260.190727db4ea"`
 - nixpkgs: `/home/dema/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60893
