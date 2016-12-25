From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `openssl ciphers ALL:-EXP:-SRP:-SEED:-CAMELLIA:-DSS:-RC2:-DES-CBC-MD5:-DES-CBC3-MD5 | grep DH-DSS-AES256-GCM-SHA384` returns a result when it shouldn't
Date: Sun, 25 Dec 2016 11:23:44 +0000
Message-ID: <21408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21408
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The underlying call, SSL_set_cipher_list, appears to not correctly parse the filter list. This occurs both from the commandline, (running `openssl ciphers ALL:-EXP:-SRP:-SEED:-CAMELLIA:-DSS:-RC2:-DES-CBC-MD5:-DES-CBC3-MD5` ) and from calling the function directly ([as AOSP's conscrypt does](https://github.com/multi-os-engine/conscrypt/blob/master/src/main/java/org/conscrypt/NativeCrypto.java#L696))


### Steps to reproduce
run `openssl ciphers ALL:-EXP:-SRP:-SEED:-CAMELLIA:-DSS:-RC2:-DES-CBC-MD5:-DES-CBC3-MD5` with 

## Technical details

* OpenSSL: 1.0.2j
* System: 17.03.git.ed5e446 (Gorilla)
* Nix version: 1.11.4
* Nixpkgs version: 17.03pre96925.1c50bdd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21408
