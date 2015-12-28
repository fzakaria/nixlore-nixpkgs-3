From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Expose Linux kernel configuration in pure Nix
Date: Mon, 28 Dec 2015 01:32:16 +0000
Message-ID: <11994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11994
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we seem to have a giant string we interpolate values into inside [common-config.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/common-config.nix). We furthermore have ad-hoc `optionalString` in there to expose certain options only for certain kernel versions.

It seems like it wouldn't be hard to generate that giant string automatically with Nix, along with a simple way to define new options scoped to particular kernel versions. It could even use the module system outside of the standard NixOS configuration mechanism!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11994
