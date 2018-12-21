From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pdfjs doesn't work in qutebrowser
Date: Fri, 21 Dec 2018 10:32:52 +0000
Message-ID: <52615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52615
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

pdf.js doesn't work in qutebrowser from unsable and 18.09 channels.

Looks like it expects pdf.js in  ` /nix/store/xd5zhx5dgcmkkqa9d3bfk9645f6wdlr9-pdfjs-1.10.100/`, but in reality it's located in `/nix/store/xd5zhx5dgcmkkqa9d3bfk9645f6wdlr9-pdfjs-1.10.100/brx1q7i84n9yzchl2yj8yz4r07862ann-source/`.

I don't know nix enough to understand where this `brx1q7i84n9yzchl2yj8yz4r07862ann-source` comes from.

### Steps to reproduce

- Install `qutebrowser`
- Run it
- type `:version`
- pdf.js support is not there

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.89, NixOS, 18.09.1763.fbb7dbdb95d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1763.fbb7dbdb95d, unstable-19.03pre162671.44b02b52ea6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


/cc @rnhmjoj  Looks like you were the latest person who touched related code https://github.com/NixOS/nixpkgs/commit/25b70085204e4324b7dc8e712735291cd6cf81ab :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52615
