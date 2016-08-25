From: "tari" <tari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyperdex: could not exec replicant
Date: Thu, 25 Aug 2016 19:26:11 +0000
Message-ID: <17995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17995
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Starting the HyperDex coordinator by running `hyperdex coordinator` does most of its work by [re-executing replicant](https://github.com/rescrv/HyperDex/blob/8d8ca6781cdfa6b72869c466caa32f076576c43d/tools/coordinator.cc#L75), which must be on `PATH`. This does not work with the current derivation.

This could be fixed either by ensuring replicant is added to PATH (would making it a propagated build input be sufficient?) or patching hyperdex to exec replicant by its store path.
### Steps to reproduce

Install hyperdex, run `hyperdex coordinator`. It fails.
## Technical details
- System: 16.03.1242.c5cbda2 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.1242.c5cbda2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17995
