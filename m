From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Instructions for local haskell packages don't seem to work
Date: Sun, 17 Feb 2019 21:15:51 +0000
Message-ID: <55969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55969
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to modify a couple of hackage packages, `hsqml`, and `hsqml-demo-morris` which depends on `hsqml`.

I took a copy of the sources, made my modifications and followed the instructions in [the docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/haskell.section.md#how-to-create-nix-builds-for-your-own-private-haskell-packages) to create `default.nix`, `shell.nix` and `hsqml.nix` in `/path/to/local/HsQML`. and `default.nix`, `shell.nix` and `hsqml-demo-morris.nix` in `/path/to/local/hsqml-demo-morris`. I also created `~/.config/nixpkgs/config.nix` as described in the docs. The only changes I made were to replace the example package names `foo` and `bar` with `hsqml` and `hsqml-demo-morris`, and to replace `ghc7102` with `ghc863`.

If I run `nix build nixpkgs.haskellPackages.hsqml`, the override appears to work: It builds the local HsQML sources.

However, if I run `nix build nixpkgs.haskellPackages.hsqml-demo-morris`, it tries to satisfy the `hsqml` dependency by building `hsqml` from nixpkgs, ignoring the override in `~/.config/nixpkgs/config.nix`.

(A simple example modification is to change the HsQML version in the local sources, so that it's obvious which sources nix is building)

I don't know why it isn't working, so I can't say whether the docs are incorrect / outdated, or whether the docs are correct and the override is broken.

Results of `nix-shell -p nix-info --run "nix-info -m"`:
 - system: `"aarch64-linux"`
 - host os: `Linux 3.10.104, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - nixpkgs: `/home/thrall/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55969
