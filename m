From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to add local modifications to firejail profiles without modifying the derivation
Date: Mon, 30 Apr 2018 21:18:35 +0000
Message-ID: <39757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39757
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Cannot modify firejail configurations for, for example, firefox, because .local file includes are pointed to /nix/store.


### Steps to reproduce
`nix-env -iA nixos.firejail && grep local /nix/store/*-firejail-*/etc/firejail/firefox.profile`

### Workaround
Replace includes to .local file to /etc/firejail/{name}.local. Could be done with sed maybe?

## Technical details
I don't think it's relevant here, but still...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.35, NixOS, 18.03.132083.06c576b0525 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.132083.06c576b0525"`
 - channels(kisik21): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39757
