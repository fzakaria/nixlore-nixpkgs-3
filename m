From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installer iso does not boot with AMD Ryzen 7 with Vega 10 integrated graphics
Date: Sun, 20 Jan 2019 17:10:48 +0000
Message-ID: <54378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54378
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using my new laptop
https://www.lenovo.com/us/en/laptops/thinkpad/thinkpad-e-series/ThinkPad-E585/p/22TP2TEE585

- AMD Ryzen™ 7 2700U quad-core (2.20GHz, up to 3.80GHz Max Boost, 4MB Cache)
- Integrated AMD Radeon™ Vega 10 Mobile Graphics

I tried using the 18.09 installer iso, the latest unstable 19.03 installer iso, the latest building `new-kernel` installer iso, and my own installer iso compiled with [nixos-generators](https://github.com/nix-community/nixos-generators) (nixos-generate -f installer-iso -c configuration.nix where configuration.nix was https://gist.github.com/ryantm/4756ab66852344007188c99a894aed51).

With all of these, grub loads, but after choosing any of the options (normal, nomodeset, debug), it freezes with a white underscore in the top left corner and no other output and no ability to change TTYs.

Any suggestions for how I can debug this more? Or, any suggestions for configuration to add to the installer iso to get it working?

cc @etu @samueldr since you were helping me on IRC with this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54378
