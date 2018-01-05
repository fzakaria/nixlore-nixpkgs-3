From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tarball.nixos.org is not working properly
Date: Fri, 05 Jan 2018 13:07:43 +0000
Message-ID: <33462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33462
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Bootstrap files are hosted on tarballs.nixos.org (see for example https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/bootstrap-files/x86_64.nix#L6 ) but this host is currently misconfigured (it returns a 404 with the message "The specified bucket does not have a website configuration")

### Steps to reproduce

Click on this link:
http://tarballs.nixos.org/stdenv-linux/x86_64/4907fc9e8d0d82b28b3c56e3a478a2882f1d700f/bootstrap-tools.tar.xz

Or,
```
mkdir -p /tmp/blah/store
mkdir -p /tmp/blah/var/nix
NIX_STORE_DIR=/tmp/blah/store NIX_LOCALSTATE_DIR=/tmp/blah/var NIX_STATE_DIR=/tmp/blah/var/nix NIX_REMOTE= NIX_CONF_DIR=/tmp/blah NIX_LOG_DIR=/tmp nix-build "<nixpkgs>" -A nix
```
After some downloading, it fails with
```
error: unable to download ‘http://tarballs.nixos.org/stdenv-linux/x86_64/4907fc9e8d0d82b28b3c56e3a478a2882f1d700f/bootstrap-tools.tar.xz’: HTTP response code said error (22)
```
## Technical details
```
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 1.11.16, channels(root): "nixos-18.03pre123588.ade98dc442e, nixos-stable-17.09.1905.a0b50eab59, nixos-unstable-18.03pre118631.66b63d2f5a", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33462
