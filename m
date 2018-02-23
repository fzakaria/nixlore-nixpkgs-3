From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: newbie help/documentation: what to do when switching to the unstable channel in nixos?
Date: Fri, 23 Feb 2018 18:01:24 +0000
Message-ID: <35411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35411
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly a bit of newbie confusion, hopefully this report can be used to improve the guides as well.

The [NixOS manual for upgrading](https://nixos.org/nixos/manual/#sec-upgrading) states that you should use `nix-channel --add {channel} nixos` followed by `nixos-rebuild switch --upgrade`, which works _great_. It later states in the next sub-section that you should use `system.autoUpgrade.channel = {channel};` and `system.autoUpgrade.enable = true;`

Here are my problems:
- I don't want to depend on a command for specifying my channel -- I want to do it the "nix way" and specify it in my `configuration.nix`. It is not obvious how to do this if I don't want `autoUpgrade` (see below).
- I would like to use `unstable` but _not_ use `autoUpgrade`. How do I do so? Do I set `system.stateVersion = "unstable"`? Can I specify a "specific date" for `unstable`?
- using `nix-channel --add` did _not_ change my `system.stateVersion`. Even worse, that statement has warnings in the automatically generated `configuration.nix` telling you not to change it until you are told to do so... but I was never told to do so. When/how should I change it for this case?
- If I _were_ interested in `autoUpgrade = true` should I _delete_ `system.stateVersion` when I use `autoUpgrade`? What should be done? it is not clear how these configs interact.
- How do I specify my channels as unstable "the nix way"? I would really like to avoid using `nix-channel --add` at all if possible and set the channels in `configuration.nix`.

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35411
