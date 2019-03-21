From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: TEXMFLOCAL should not point to TEXMFDIST
Date: Thu, 21 Mar 2019 10:26:39 +0000
Message-ID: <58026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58026
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TEXMF defines the order in which files are read in texmf.cnf

```
TEXMF = {
  $TEXMFAUXTREES$TEXMFCONFIG,
  $TEXMFVAR,
  $TEXMFHOME,
  !!$TEXMFLOCAL,
  !!$TEXMFSYSCONFIG,
  !!$TEXMFSYSVAR,
  !!$TEXMFDIST}
```
The idea is that TEXMFSYSVAR and TEXMFCONFIG files take precedence over files distributed with TEXMFDIST, so there is a way for the user to override configuration files. Our texmf.cnf lists:

```
% The main tree of distributed packages and programs:
TEXMFDIST = $TEXMFROOT/texmf
% TEXMFSYSVAR, where *-sys store cached runtime data.
TEXMFSYSVAR = $TEXMFROOT/texmf-var
% TEXMFSYSCONFIG, where *-sys store configuration data.
TEXMFSYSCONFIG = $TEXMFROOT/texmf-config
```
This seems all fine, except that our derivation also makes TEXMFLOCAL point to TEXMFDIST as well, and this destroys override-ability.
```
% Local additions to the distribution trees.
TEXMFLOCAL = /nix/store/hd53vrfqj7j3cb178x5zk5019kf7dc5g-texlive-combined-2018/share/texmf
```
My suggestion is to use a separate and empty $out/share/texmf-local for TEXMFLOCAL.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58026
