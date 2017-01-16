From: "rqcy" <rqcy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnupg: unknown trust model 'tofu+pgp'
Date: Mon, 16 Jan 2017 10:31:48 +0000
Message-ID: <21923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21923
X-GitHub-Login: rqcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GPG does not recognize option:

    trust-model tofu+pgp

in gpg.conf.

### Steps to reproduce

place "trust-model tofu+pgp" in ~/.gnupg/gpg.conf

and try to use gpg, e.g., gpg2 -d asdf.gpg

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

nixos-version
16.09.1465.fd1dbe5 (Flounder)

* Nix version: (run `nix-env --version`)

nix-env --version
nix-env (Nix) 1.11.4

* gnupg version

gpg2 --version
gpg (GnuPG) 2.1.15
libgcrypt 1.7.3
Copyright (C) 2016 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <https://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

Home: /root/.gnupg
Supported algorithms:
Pubkey: RSA, ELG, DSA, ECDH, ECDSA, EDDSA
Cipher: IDEA, 3DES, CAST5, BLOWFISH, AES, AES192, AES256, TWOFISH,
        CAMELLIA128, CAMELLIA192, CAMELLIA256
Hash: SHA1, RIPEMD160, SHA256, SHA384, SHA512, SHA224
Compression: Uncompressed, ZIP, ZLIB, BZIP2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21923
