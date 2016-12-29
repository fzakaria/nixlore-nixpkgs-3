From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS VMs: `boot.tmpOnTmpfs` tmpfs masks 9P mount-points
Date: Thu, 29 Dec 2016 08:31:52 +0000
Message-ID: <21490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21490
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In a NixOS virtual machine (the sort started with `run-<hostname>-vm`), there are two directories, `/tmp/shared` and `/tmp/xchg`, intended for exchanging data with the host via 9P.

If the VM's NixOS configuration includes `boot.tmpOnTmpfs = true`, that option causes an empty tmpfs to be mounted at `/tmp` *after* `/tmp/shared` and `/tmp/xchg` are mounted, thus rendering those two directories inaccessible.

### Steps to reproduce

- Build and run such a VM with `boot.tmpOnTmpfs = true`.
- With `findmnt` or `mount | grep`, note that `/tmp/shared` and `/tmp/xchg` are indeed 9P mount-points, and that `/tmp` is indeed a tmpfs.
- With `ls /tmp`, note that `/tmp` does not contain a directory named `shared` or `xchg`.

## Technical details

* System: NixOS `17.03pre97748.da70d3d (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `"17.03pre94694.fa4167c"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21490
