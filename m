From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Termite broken
Date: Sun, 22 Jan 2017 00:03:49 +0000
Message-ID: <22026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22026
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package `termite` has been [marked as broken](https://github.com/NixOS/nixpkgs/commit/189f64d8e7f6a5213ba639bd48638f1db057eaa9). Trying to install results in the following error:

```
vteseq.cc:3419:42: error: call of overloaded 'vteseq_n_lookup(const char*&, int&)' is ambiguous
   seqhandler = vteseq_n_lookup (name, len);
```

Why was the package marked as broken? Is there a way to help fix it?

### Steps to reproduce

`nix-env -Paq nixpkgs.termite`

## Technical details

* System:
```
LSB Version:    core-9.20160110ubuntu5-amd64:core-9.20160110ubuntu5-noarch:printing-9.20160110ubuntu5-amd64:printing-9.20160110ubuntu5-noarch:security-9.20160110ubuntu5-amd64:security-9.20160110ubuntu5-noarch
Distributor ID: Ubuntu
Description:    Ubuntu 16.10
Release:        16.10
Codename:       yakkety
```
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `"17.03pre99246.dc64133"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22026
