From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Creating a package that add a console keymap
Date: Thu, 29 Jan 2015 13:31:43 +0000
Message-ID: <6060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6060
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I am currently playing around with NixOS in a VM, and one of the things that I really need before switching to it is the dvorak programmer key mapping for console (X has this keymap by default, but not kbd).

I tried to create my own little [package for it](https://github.com/Mayeu/nixpkgs/blob/add_dvp/pkgs/data/keymaps/dvp/default.nix) but the keymap is not availlable after install with `loadkeys dvp`. Obvisouly there is some kbd configuration going on that I do not know about that only check its own store path.

My other solution was to patch kbd to add the keymap, but I think it would be better to have it in a separate package.

Any idea how can I package a console keymap and make it loadable with `loadkeys keymap_short_name` ?

Edit: I know I can do `loadkeys full_path_of_the_keymap`, but that will mean upgrading this nix-store path in my `/etc/nixos/configuration.nix` every time the keymap is upgraded. Which is less obvious and easy than simply provide the name of the keymap.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6060
