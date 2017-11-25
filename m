From: "rowhit" <rowhit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GnuTLS fails to build for non-default nix store: Several packages fails to build because of mismatched sha256 hash
Date: Sat, 25 Nov 2017 23:02:48 +0000
Message-ID: <32052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32052
X-GitHub-Login: rowhit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to build multiple packages form nix channels nixpkgs-unstable and nixos-17.09 to a non-default nix store. Some of the packages fails to build complaining sha256sum hash mismatch. However, when I see the binary available for the same packages in the nix channels. As long as the nix is built with a different storeDir and stateDir, it should be fine. Many common packages are building fine except few. I am wondering if there is a way to override these default if not specified as override option in the package definition itself. I have heard about overlay but haven't been able to get it working.   

### Steps to reproduce
nix-env -iA nixpkgs.slurm -j32
with storeDir=$HOME/opt/nix/store
with stateDir=$HOME/opt/nix/state

## Technical details
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 2.6.32-696.16.1.el6.x86_64`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32052
