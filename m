From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] clutter*, cogl: remove unused versions
Date: Sun, 25 Sep 2016 15:10:16 +0000
Message-ID: <18955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18955
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This switches to the new versions as default and removes the (now) unused old versions to clean up the clutter (how fitting :laughing:)
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

 #18952 should have helped avoiding this....
If you look at the changes, you'll see that I inherit from and to `all-packages` and `gnome3` in both directions which would be avoided by reorganizing..

I'll look into cleaning the remaining stuff (clutter, cogl, eventually vala) when I find time.

Note that I did not really change the `default.nix` files but rather did overwrite it with the newest version 

CC @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18955
base-commit: c049fd4a31abc80c69e58cc40393b94eecba061b
