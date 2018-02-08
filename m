From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PyQt5 broken
Date: Thu, 08 Feb 2018 14:29:36 +0000
Message-ID: <34737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34737
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
PyQt5 is broken on master.


### Steps to reproduce
```
$ nix-build -A python3.pkgs.pyqt5
qwebchannel.cpp:263:31: fatal error: moc_qwebchannel.cpp: No such file or directory
 #include "moc_qwebchannel.cpp"
                               ^
```


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.1, NixOS, 18.03.git.355de06 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0pre5889_c287d731`
 - channels(root): `"nixos-18.03pre126729.2e4aded3669"`
 - channels(rschuetz): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34737
