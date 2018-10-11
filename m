From: "sballert" <sballert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 404 error with `fetchFromGitLab`
Date: Thu, 11 Oct 2018 14:54:48 +0000
Message-ID: <48215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48215
X-GitHub-Login: sballert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I try to install emacs with the `shrink-path` package from melpa, which uses `fetchFromGitLab` to get the source, but it results in the following error:

`curl: (22) The requested URL returned error: 404 Not Found`
`error: cannot download source from any mirror`

When I use another emacs melpa package that uses `fetchFromGitLab` (e.g. `csv`), it results in the same error.

### Steps to reproduce
I use the following nix expression:
```
{ pkgs ? import <nixpkgs> {} }:

let
  myEmacs = pkgs.emacs;
  emacsWithPackages = (pkgs.emacsPackagesNgGen myEmacs).emacsWithPackages;
in
  emacsWithPackages (epkgs: (with epkgs.melpaPackages; [
    shrink-path
  ]))
```
`https://gitlab.com/api/v4/projects/bennya%2Fshrink-path.el/repository/archive.tar.gz?sha=a94c80743280fe317cf56cd4d4cd6385ce9e3dfb` is the used source url of the package.

`curl https://gitlab.com/api/v4/projects/bennya%2Fshrink-path.el/repository/archive.tar.gz?sha=a94c80743280fe317cf56cd4d4cd6385ce9e3dfb` results also in a 404 error.

## Technical details

This is the expression that generates the url in `fetchFromGitLab`. Maybe this is wrong, but I don't know how to fix it.

`url = "https://${domain}/api/v4/projects/${lib.optionalString (group != null) "${group}%2F"}${owner}%2F${repo}/repository/archive.tar.gz?sha=${rev}";`

Output of `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 19.03pre154487.0a7e258012b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre154487.0a7e258012b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48215
