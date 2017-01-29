From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nscd failing to start with defaults in NixOS 16.09
Date: Sun, 29 Jan 2017 15:23:04 +0000
Message-ID: <22267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22267
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It looks like the default configuration for nscd is broken, causing the service to timeout at launch. I am not familiar with nscd's configuration and I don't really need it, but disabling the service to workaround this doesn't seem great.

Anyone familiar with nscd's configuration that might have some insights into why it is failing?

### Steps to reproduce

Deploy NixOS 16.09
Run nscd as a command

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

nix-env (Nix) 1.11.6

"16.09.1589.4281374"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22267
