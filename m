From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Semantically tag CVE patches
Date: Tue, 24 May 2016 08:57:07 +0000
Message-ID: <15660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15660
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose we add `cvePatches` attribute to `mkDerivation`. 
### Motivation

Given recent announcement of [vulnix](https://blog.flyingcircus.io/2016/05/20/introducing-vulnix-a-vulnerability-scanner-for-nixos/), it's clear we need a way to identify if a specific version of software has patches applied. A lot of times we have to patch existing version, for example `unzip` has 7 CVE patches on `16.03`.
### Implementation
- It should be a list of CVE patches that should be applied in `patchPhase`. The name of the patch denotes the CVE being patched
- Stdenv builder would then create `$out/nix-support/CVE-BLABLA` for each of them. This way CVE scanning software can see what is already applied

Thoughts?

cc @peti @copumpkin @ctheune @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15660
