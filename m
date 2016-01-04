From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra job for Darwin isn't building/caching enough to avoid builds for nix-shell
Date: Mon, 04 Jan 2016 14:03:59 +0000
Message-ID: <12134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12134
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a brand new install of Nix on a brand new Mac OS install, I run
```
nix-build '<nixpkgs>' -A python
```
and am able to get everything from the binary cache. Now with that cached, I run
```
nix-shell -p python
```
and have to build lots of stuff (not including python). Anyone know what needs to be part of the Hydra job to make `nix-shell` less annoying?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12134
