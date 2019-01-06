From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Warning: name collision in input Nix expressions, skipping
Date: Sun, 06 Jan 2019 07:39:29 +0000
Message-ID: <53482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53482
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
mudrii@nixos ~ $ nix-env -u '*'
mudrii@nixos ~ $ nix-channel --update nixos
unpacking channels...
mudrii@nixos ~ $ nix-env -u '*'
warning: name collision in input Nix expressions, skipping '/home/mudrii/.nix-defexpr/channels_root/nixos'

### Steps to reproduce
From normal user run 
nix-channel --update nixos
nix-env -u '*'

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
mudrii@nixos ~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.13, NixOS, 19.03pre165037.eebd1a92637 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(mudrii): `"nixos-19.03pre165037.eebd1a92637"`
 - channels(root): `"nixos-19.03pre165037.eebd1a92637"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53482
