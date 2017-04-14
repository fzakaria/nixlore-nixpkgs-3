From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bug: do not hardcode the location of ca-certificates.crt
Date: Fri, 14 Apr 2017 22:27:58 +0000
Message-ID: <24911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24911
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There are quite a few packages in nixpkgs where the certificate file is hardcoded to /etc/ssl/certs/ca-certificates.crt which on my Fedora system leads to for example this error:

$ git fetch origin
fatal: unable to access 'https://github.com/NixOS/nixpkgs.git/': error setting certificate verify locations:
  CAfile: /etc/ssl/certs/ca-certificates.crt
  CApath: none

as Fedora uses different names for the certificates.

### Steps to reproduce

1. install Fedora
2. install Nix
3. install Git
4. run Git with some operation (like push)

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24911
