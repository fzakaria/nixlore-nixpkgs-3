From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apacheHttpd/services.httpd fails to start stating mod_md support is unavailable
Date: Mon, 19 Nov 2018 15:37:51 +0000
Message-ID: <50740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50740
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Adding SSLCACertificateFile to my apache config is causing apache to fail to start stating "mod_md support is unavailable". I don't know what mod_md is but taking a quick look online this looks completely unrelated.

Probably found the same issue here: https://bugzilla.redhat.com/show_bug.cgi?id=1562413
Possibly also: https://www.mail-archive.com/debian-apache@lists.debian.org/msg16757.html

### Steps to reproduce
Add a SSLCACertificateFile to your apache extraConfig:
services.httpd.extraConfig = ''
  LogLevel debug
  SSLCACertificateFile /etc/ssl/certs/gd_bundle.crt
'';

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.78, NixOS, 18.09.1127.c341f56928c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.1127.c341f56928c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50740
