From: "jamescostian" <jamescostian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config request: put in useDHCP stuff in hardware-configuration.nix
Date: Mon, 18 Nov 2019 02:30:03 +0000
Message-ID: <73595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73595
X-GitHub-Login: jamescostian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, `hardware-configuration.nix` contains hardware-specific details, while `configuration.nix` is made to be more easily shared. But `nixos-generate-config` puts things like `networking.interfaces.enp0s31f6.useDHCP = true;` in `configuration.nix` on some machines, and puts things like ` networking.interfaces.wlo1.useDHCP = true;` in `configuration.nix` on other computers.

When installing on a machine, one may try to use `nixos-generate-config` on it, and then copy a `configuration.nix` from another computer - but that won't put the correct `useDHCP` incantations in unless you have the same network interfaces on both machines!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73595
