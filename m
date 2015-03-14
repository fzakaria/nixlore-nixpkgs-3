From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: document design behind `/run/opengl-driver`
Date: Sat, 14 Mar 2015 10:53:31 +0000
Message-ID: <6802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6802
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an explanation of what is going on [here](https://github.com/NixOS/nixpkgs/blob/aa564bbac53fe8977f551b06c39458389747d3e7/pkgs/development/libraries/mesa/default.nix#L14) but I couldn’t find anything on _why_ is it this way.

Currently this adds extra burden on non-NixOS as the symlink has to be maintained. To make things even more complicated the actual destination of the symlink on NixOS is a package that merges multiple drivers and it is not in nixpkgs, it is generated inside a nixos module.

Why is it necessary to find drivers at runtime?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6802
