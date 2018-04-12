From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt510 binaries broken on 18.03 on non-NixOS
Date: Thu, 12 Apr 2018 09:22:09 +0000
Message-ID: <38832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38832
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to run qt510 binaries on 18.03, they fail with:
```
error while loading shared libraries: libQt5Core.so.5: cannot open shared object file: No such file or directory
```
### Steps to reproduce
Use nixos-18.03 channel and run
```
nix-shell --pure -p qt510.qtbase --run 'uic --help'
nix-shell -p qt510.qtconnectivity --run 'sdpscanner --help'
nix-shell --pure -p owncloud-client --run 'owncloudcmd --help'
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 3.16.7-53-desktop, openSUSE, 13.2 (Harlequin)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(jkemet): `"nixos-17.03-17.03.1949.78e9665b48f, nixos-17.09-17.09.3238.e984f9e48e1, nixos-18.03-18.03.131950.1c52531bbe9, nixpkgs-18.03"`
 - nixpkgs: `/home/jkemet/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38832
