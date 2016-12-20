From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bundle an expression that produces the smallest viable NixOS image
Date: Tue, 20 Dec 2016 20:41:50 +0000
Message-ID: <21315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21315
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we have a canonical configuration.nix and script wrapper that produces the smallest self-sufficient NixOS image we can achieve, that can then be expanded into a more complete system?

Basically, I'd expect it to have:

1. Almost nothing in `environment.systemPackages` (then again, I want that in all my images 😛)
2. Kernel, grub, partition table, filesystem
3. `systemd`
4. Basic setup for `nix-daemon` and a RO store
5. `sshd`
6. A configuration.nix that results in no changes if you `nixos-rebuild` from within the image

I know that we have a minimal.nix module but the result of that still includes a load of stuff that you don't need to get started.

It'd be interesting to include the image in Hydra and plot its size over time to make sure we don't accidentally pick up silly things in runtime closures.

My goal would be for it to not be much bigger than comparable offerings from Alpine Linux and the like. It would probably be larger at first, but we could whittle it down over time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21315
