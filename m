From: "spearman" <spearman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Listing clang before or after clang-tools in buildInputs results in a different clangd version.
Date: Wed, 25 Dec 2019 06:43:18 +0000
Message-ID: <76486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76486
X-GitHub-Login: spearman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The version of clangd depends on whether clang is listed before or after clang-tools in the buildInputs of mkShell.

**To Reproduce**
```
$ nix-shell --expr 'with import <nixpkgs> {}; mkShell { buildInputs = [ clang clang-tools ]; }'
% clangd --version
clangd version 7.1.0 (tags/RELEASE_710/final)
% exit
$ nix-shell --expr 'with import <nixpkgs> {}; mkShell { buildInputs = [ clang-tools clang ]; }'
% clangd --version
/nix/store/1awkf4hm1ljmg47hm2yk1bmrqr13n3zi-clang-tools-8.0.1/bin/clangd: line 9: $path${path':'}$1: bad substitution
clangd version 8.0.1 (tags/RELEASE_801/final)
```
**Expected behavior**
I could be misusing the clang-tools package, but I wouldn't expect the order of buildInputs to determine which version of a tool gets installed.

**Additional context**
Even though there is a 'bad substitution' error in the second case with 8.0.1 (clang listed after clang-tools), this is the order that "works" for me. If clang is listed *before* clang-tools resulting in clangd 7.0.1, clangd is unable to find stdio.h when using it with vim-lsp. If clang is listed after clang-tools, then clangd 8.0.1 can find stdio.h.

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.91, NixOS, 19.09.1685.e9ef090eb54 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1685.e9ef090eb54"`
 - channels(spearman): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ clang, clang-tools ]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76486
