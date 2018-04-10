From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS 0.7.7 leads to disappearing files
Date: Tue, 10 Apr 2018 01:52:52 +0000
Message-ID: <38666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38666
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See https://github.com/zfsonlinux/zfs/issues/7401 -- it looks like ZoL 0.7.7 has a bug that can lead to data loss. They seem to recommend rolling back to 0.7.6 until there's a fix available.

### Steps to reproduce

I was able to reproduce using this script: https://gist.github.com/trisk/9966159914d9d5cd5772e44885112d30

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(shosti): `""`
 - channels(root): `"nixos-18.03.131807.489a14add9a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38666
