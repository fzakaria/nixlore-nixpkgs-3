From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to show configs from `nested.clone` in the grub menu
Date: Sun, 05 Aug 2018 10:03:56 +0000
Message-ID: <44495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44495
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I need to switch the proxy configuration of my system based on the network I am on. For this purpose, I have a defined a cloned configuration with the proxy set. When I need to switch, I use

>   $ sudo /run/current-system/fine-tune/child-1/bin/switch-to-configuration test

to switch to the configuration with proxy enabled.

Is there a way to select the configuration to use on boot through grub rather than using the command line after booting ? PR #23458 talks about using profiles to add entries to grub menu but it seems to require a separate nixos-rebuild with the required profile.

On a side note, the documentation on `config.nested.clone` and `config.nested.children` is very sparse. The below link from the mailing list is the only one I found with an example.

[1] [Nix-dev] nixos-rebuild without Internet - <https://nixos.org/nix-dev/2017-June/023965.html>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44495
