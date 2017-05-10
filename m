From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lshd service not work
Date: Wed, 10 May 2017 16:15:36 +0000
Message-ID: <25676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25676
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Not start lshd service with systemctl


### Steps to reproduce
configuration.nix
  services.lshd.enable = true;
  services.lshd.portNumber = [ 22 ];
  services.lshd.passwordAuthentication = false;
  services.lshd.publicKeyAuthentication = true;

If run sudo /nix/store/....-unit-script/bin/lshd-start - working

## Technical details

* System: NixOS: `nixos-17.09`
* Nix version: 1.11.9
* Nixpkgs version: "17.09pre106916.c5badb123a"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25676
