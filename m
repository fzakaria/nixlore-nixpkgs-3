From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice ignores /etc/libreoffice/sofficerc
Date: Fri, 06 Jul 2018 04:34:45 +0000
Message-ID: <43099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43099
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

LibreOffice is supposed to read configuration from /etc/libreoffice/sofficerc but it is being ignored. 

According to ```strace scalc```, there are no reads (or attempted reads) of that file. Instead it is reading $out/lib/libreoffice/program/sofficerc

### Steps to reproduce

1. Stick this into ```/etc/libreoffice/sofficerc```:
```
[Bootstrap]
Logo=0
```
2. Run any LibreOffice program
3. Notice that the splash screen appears (which shouldn't be the case).

Cc: @viric @7c6f434c 


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.3, NixOS, 18.09.git.f97c6dfb275M (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03pre121670.4cbbecc85db"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43099
