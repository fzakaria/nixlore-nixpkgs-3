From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot import opencv python module
Date: Sat, 06 Jul 2019 01:22:01 +0000
Message-ID: <64363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64363
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When attempting to run a minimal python file:

    import cv2

While having the python package `opencv` installed, I receive 

    ModuleNotFoundError: No module named 'cv2'

### Steps to reproduce

    $ nix-shell -p "python3.withPackages(ps: with ps; [ opencv ])"
    $ echo "import cv2" | python3 -

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 19.03.173054.754763ff4ba (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173054.754763ff4ba"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64363
