From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problems building python36Packages.cython on aarch64 on latest nixos-unstable
Date: Fri, 01 Jun 2018 06:27:01 +0000
Message-ID: <41347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41347
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to install python36Packages.cython on my raspberry pi. It works if I go in to the cython's file `pkgs/development/python-modules/Cython/default.nix` and add `doCheck = false;` and build it. Then it's fine.

So I think it has something to do with `numpy`.

### Steps to reproduce

I have a complete build log from running: `nix-build -A python36Packages.cython 2> log` here: https://ptpb.pw/jkjC

It only took 15.49 hours or so to run on that hardware :smile:, I haven't enabled more than one build core.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"aarch64-linux"`
 - host os: `Linux 4.16.11, NixOS, 18.09.git.5b468ea6b1d (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.09pre140920.5b468ea6b1d"`
 - nixpkgs: `/etc/nixos/nixpkgs`

cc @FRidh maybe?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41347
