From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice-base: ODBC is broken
Date: Wed, 16 Jan 2019 20:58:23 +0000
Message-ID: <54100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54100
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

LibreOffice Base can't use ODBC on NixOS 18.09.

### Steps to reproduce

Open LibreOffice Base. Connect to an existing database. Select ODBC. Next. Press Browse.
"Could not load the program library libodbc.so or it is corrupted. The ODBC data source selection is not available."

unixODBC is in systemPackages. Configuration includes:

```
  environment.unixODBCDrivers = with pkgs.unixODBCDrivers; [ sqlite psql ];
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.79, NixOS, 18.09.1922.97e0d53d669 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1922.97e0d53d669"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54100
