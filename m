From: "ollieh" <ollieh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Synergy has no encryption plugin
Date: Thu, 16 Jun 2016 17:51:50 +0000
Message-ID: <16277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16277
X-GitHub-Login: ollieh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Synergy doesn't seem to have the encryption plugin installed, and there is no configuration options in the Synergy client or server services to enable encryption.
@aszlig
### Steps to reproduce

`synergyc -f --enable-crypto SERVER_ADDRESS_GOES_HERE` results in the message "crypto disabled because of ns plugin not available", and the client does not connect to a SSL enabled server.
## Technical details

The version of synergy I have installed is `synergy-1.7.5`.
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre83100.25e3c09 (Flounder)
- Nix version: (run `nix-env --version`)
  1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  16.09pre83100.25e3c09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16277
