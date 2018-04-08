From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google compute image build generating empty tarball on btrfs root fs
Date: Sun, 08 Apr 2018 08:36:52 +0000
Message-ID: <38608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38608
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The mainter script to generate the google cloud tarball generates an empty tarball.

### Steps to reproduce
```
$ nix-build '<nixpkgs/nixos>' -A config.system.build.googleComputeImage --arg configuration "{ imports = [ <nixpkgs/nixos/modules/virtualisation/google-compute-image.nix> ]; }" -o gce
...
...
$ du -h  ./gce/nixos-image-18.03.131807.489a14add9a-x86_64-linux.raw.tar.gz
4.0K    ./gce/nixos-image-18.03.131807.489a14add9a-x86_64-linux.raw.tar.gz
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.131807.489a14add9a"`
 - channels(ac): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38608
