From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exa package is broken on nixos 18.09 channel
Date: Mon, 15 Oct 2018 22:24:51 +0000
Message-ID: <48489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48489
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
exa is not in path after installation on nixos 18.09. For some reason the binary ends up in the $out/lib directory instead of the $out/bin directory after installation. I was using nixos unstable until recently and this was not an issue there. This only seems to affect the latest release branch which is odd because the package has no major changes. 

I built the packages locally (without cache.nixos.org) just to test. Exa from "master" builds correctly, as does the "unstable-aarch64" branch and "release-18.03", but when I build it from the "release-18.09" branch I had the same result as described above. It must be caused by some change in the dependencies because the package has not changed from the "release-18.09" branch to the "master" branch.

### Steps to reproduce
Install exa from the nixos-18.09 channel and it will not be in your path. The binary will be located in /nix/store/$out/lib/exa instead

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.14, NixOS, 18.09.892.c06f5302f63 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(nrd): `"nixos-18.09.892.c06f5302f63"`
 - nixpkgs: `/home/nrd/.nix-defexpr/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48489
