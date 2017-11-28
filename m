From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot compile gnutls (ftp problem)
Date: Tue, 28 Nov 2017 18:42:01 +0000
Message-ID: <32147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32147
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hello,

Nix downloads the gnutls sources using ftp (I guess that it's the only way to bootstrap TLS). However, curl cannot download this ftp files, while wget has no problem at all. Because of that gnutls cannot be installed, and my raspberry installation is quite useless.

### Steps to reproduce

Try to install gnutls, or a program that need gnutls on a system that do not have binary for it (like my raspberry). It will fail with a timeout during the downloading of the file [ftp://ftp.gnutls.org/gcrypt/gnutls/v3.5/gnutls-3.5.15.tar.xz](ftp://ftp.gnutls.org/gcrypt/gnutls/v3.5/gnutls-3.5.15.tar.xz). The problem seems to be that curl cannot download this ftp file (while wget success... why ?).

```
$ curl ftp://ftp.gnutls.org/gcrypt/gnutls/v3.5/gnutls-3.5.15.tar.xz -O out.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:20 --:--:--     0^C


$ wget ftp://ftp.gnutls.org/gcrypt/gnutls/v3.5/gnutls-3.5.15.tar.xz
--2017-11-28 19:31:21--  ftp://ftp.gnutls.org/gcrypt/gnutls/v3.5/gnutls-3.5.15.tar.xz
           => « gnutls-3.5.15.tar.xz.4 »
Résolution de ftp.gnutls.org (ftp.gnutls.org)… 217.69.76.55
Connexion à ftp.gnutls.org (ftp.gnutls.org)|217.69.76.55|:21… connecté.
Ouverture de session en tant que anonymous… Session établie.
==> SYST ... terminé.    ==> PWD ... terminé.
==> TYPE I ... terminé.  ==> CWD (1) /gcrypt/gnutls/v3.5 ... terminé.
==> SIZE gnutls-3.5.15.tar.xz ... 7238928
==> PASV ... terminé.    ==> RETR gnutls-3.5.15.tar.xz ... terminé.
Taille : 7238928 (6,9M) (non certifiée)

gnutls-3.5.15.tar.xz.4                100%[======================================================================>]   6,90M  2,26MB/s    ds 3,1s    

2017-11-28 19:31:24 (2,26 MB/s) - « gnutls-3.5.15.tar.xz.4 » sauvegardé [7238928]

```

## Technical details


```
 - system: `"armv6l-linux"`
 - host os: `Linux 4.9.41, NixOS, 18.03.git.66b63d2f5a (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03.git.66b63d2f5a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32147
