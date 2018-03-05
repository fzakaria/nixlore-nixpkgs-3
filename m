From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GIMP: does not reuse already running GIMP instance
Date: Mon, 05 Mar 2018 13:02:16 +0000
Message-ID: <36341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36341
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When GIMP is already running and I open another image from the commandline, the image should be opened in the already running GIMP instance (except if I use --new-instance).

But this is not the case; instead, a new GIMP instance is opened.

### Steps to reproduce

$ gimp a
wait until GIMP has started
$ gimp b

Now, there are 2 GIMP instances / 2 GIMP windows instead of one.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.75, NixOS, 17.09.3037.883a4ebe7ee (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.12pre5788_e3013543`
 - channels(root): `"nixos-17.09.3037.883a4ebe7ee"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36341
