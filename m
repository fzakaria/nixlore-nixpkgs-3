From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broken package: Tiled
Date: Sat, 31 Dec 2016 03:10:59 +0000
Message-ID: <21540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21540
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nix-env -iA nixos.tiled`

On launch:

```
~❯ tiled
Cannot mix incompatible Qt library (version 0x50601) with this library (version 0x50602)
[1]    22746 abort      tiled
```

I thought 4a371795a687146df94a390b876f645553cf6665 had broken it, but its ancestors b6092775cb7e4eb0ea047106037eb524146018fa and 1076c93de3778f818d7e4cfe68b5232808f34fa0 had the same problem. IIRC I once ran tiled successfully on one of those revisions...

## Technical details

* System: `17.03.git.7634b41 (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `"17.03pre97896.d15c62a"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21540
