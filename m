From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix does not use binary cache for LibreOffice
Date: Mon, 22 Jan 2018 21:26:46 +0000
Message-ID: <34164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34164
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
NixOS builds LibreOffice from source even though it exists in the binary cache. Even though the jobs for libreoffice are succeeding [on hydra](https://hydra.nixos.org/job/nixos/release-17.09/nixpkgs.libreoffice.x86_64-linux) for a few days, my system keeps building libreoffice when I start a nix-shell with it or add it to my sys configuration.
Since I haven't heard from anyone else about this, I think I might be the only one having this issue. In this case I'd like to kindly ask for help, since I updated nix-channel multiple times, this does not happen with any other package I tested and I don't know what causes this.


### Steps to reproduce
nix-shell -p libreoffice


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.14, NixOS, 17.09.2826.5141f28405e (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2826.5141f28405e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34164
