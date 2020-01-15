From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross-compilation with useLLVM fails: infinite recursion encountered
Date: Wed, 15 Jan 2020 17:49:07 +0000
Message-ID: <77779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77779
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`useLLVM = true;` results in evaluation failures:
```
error: while evaluating the attribute 'defaultNativeBuildInputs' of the derivation 'stdenv-linux' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/default.nix:83:14:
while evaluating the attribute 'llvmPackages_8.lldClang' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/development/compilers/llvm/8/default.nix:90:5:
while evaluating 'wrapCCWith' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/top-level/all-packages.nix:8915:5, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/development/compilers/llvm/8/default.nix:90:16:
while evaluating 'callPackageWith' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/lib/customisation.nix:117:35, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/top-level/all-packages.nix:8925:7:
while evaluating 'makeOverridable' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/lib/customisation.nix:67:24, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/lib/customisation.nix:121:8:
while evaluating anonymous function at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/build-support/cc-wrapper/default.nix:8:1, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/lib/customisation.nix:69:16:
while evaluating the attribute 'stdenv' of the derivation 'glibc-2.27-x86_64-unknown-linux-gnu' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating the attribute 'defaultNativeBuildInputs' of the derivation 'stdenv-linux' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/default.nix:83:14:
while evaluating the attribute 'bintools' of the derivation 'x86_64-unknown-linux-gnu-clang-wrapper-8.0.1' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/make-derivation.nix:191:11:
while evaluating the attribute 'bintools_bin' of the derivation 'x86_64-unknown-linux-gnu-llvm-binutils-wrapper-8.0.1' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/make-derivation.nix:191:11:
while evaluating the attribute 'buildCommand' of the derivation 'llvm-binutils-8.0.1' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'buildInputs' of the derivation 'lld-8.0.1' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/make-derivation.nix:191:11:
while evaluating the attribute 'buildInputs' of the derivation 'llvm-8.0.1' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/make-derivation.nix:191:11:
while evaluating the attribute 'buildInputs' of the derivation 'libxml2-2.9.10' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/make-derivation.nix:191:11:
while evaluating the attribute 'CPPFLAGS' of the derivation 'python3-3.7.6' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/make-derivation.nix:191:11:
while evaluating anonymous function at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/development/interpreters/python/cpython/default.nix:60:25, called from undefined position:
while evaluating 'spliceReal' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/top-level/splice.nix:28:16, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/top-level/splice.nix:72:65:
while evaluating 'tryGetOutputs' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/top-level/splice.nix:63:25, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/top-level/splice.nix:78:30:
while evaluating 'getOutputs' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/top-level/splice.nix:66:22, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/top-level/splice.nix:65:12:
while evaluating 'genAttrs' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/lib/attrsets.nix:291:21, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/top-level/splice.nix:66:29:
while evaluating 'optionalAttrs' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/lib/attrsets.nix:331:25, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/top-level/splice.nix:65:24:
while evaluating the attribute 'openssl' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/top-level/all-packages.nix:13531:3:
while evaluating the attribute 'openssl_1_1' at undefined position:
while evaluating 'mkAttrOverridable' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/lib/customisation.nix:133:33, called from undefined position:
while evaluating 'makeOverridable' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/lib/customisation.nix:67:24, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/lib/customisation.nix:133:36:
while evaluating anonymous function at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/lib/customisation.nix:133:53, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/lib/customisation.nix:69:16:
while evaluating the attribute 'openssl_1_1' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/development/libraries/openssl/default.nix:146:3:
while evaluating 'common' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/development/libraries/openssl/default.nix:10:12, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/development/libraries/openssl/default.nix:146:17:
while evaluating 'mkDerivation' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/make-derivation.nix:22:5, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/development/libraries/openssl/default.nix:10:65:
while evaluating 'extendDerivation' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/lib/customisation.nix:139:43, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/make-derivation.nix:315:7:
while evaluating anonymous function at /nix/store/g8vqik1viqqq3gn9kqzlwnkp697jakqa-nix-2.3.2/share/nix/corepkgs/derivation.nix:4:1, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/make-derivation.nix:325:10:
while evaluating 'optional' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/lib/lists.nix:254:20, called from /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/make-derivation.nix:100:29:
while evaluating the attribute 'cc.isGNU' at /nix/store/21lp2bmks10v2b9mzhzcayqdlk5x9wbw-nixexprs.tar.xz/pkgs/stdenv/generic/default.nix:158:14:
infinite recursion encountered, at undefined position
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix eval -I nixpkgs=https://nixos.org/channels/nixos-unstable-small/nixexprs.tar.xz --raw '(import <nixpkgs> { crossSystem = { system = builtins.currentSystem; useLLVM = true; }; }).stdenv' --show-trace`
2. observe explosion
3.  `nix eval -I nixpkgs=https://nixos.org/channels/nixos-19.09/nixexprs.tar.xz --raw '(import <nixpkgs> { crossSystem = { system = builtins.currentSystem; useLLVM = true; }; }).stdenv'`
4. observe no explosion

**Expected behavior**

stdenv evaluates

**Additional context**

At time of writing, `nixos-unstable` works and does not yet have this issue.

**Metadata**

NixOS, 20.03.git.cd6ac55

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- stdenv
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77779
