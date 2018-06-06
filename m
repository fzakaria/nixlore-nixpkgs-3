From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: localSystem.config not using the remote builder
Date: Wed, 06 Jun 2018 18:39:17 +0000
Message-ID: <41599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41599
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying this command:
```
~ $ nix-build '<nixpkgs>' --arg localSystem '{config="x86_64-unknown-linux-musl";}' -A netbsd.compat
error: while evaluating the attribute 'HOST_SH' of the derivation 'bsd-compat-netbsd-7.1.2' at /nix/store/s94kfkk91j5fvfq98431h1rk3g9071sk-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'depsBuildBuild' of the derivation 'bash-4.4-p19' at /nix/store/s94kfkk91j5fvfq98431h1rk3g9071sk-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating 'getOutput' at /nix/store/s94kfkk91j5fvfq98431h1rk3g9071sk-nixpkgs/nixpkgs/lib/attrsets.nix:450:23, called from undefined position:
while evaluating anonymous function at /nix/store/s94kfkk91j5fvfq98431h1rk3g9071sk-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:89:17, called from undefined position:
while evaluating the attribute 'stdenv.cc' at /nix/store/s94kfkk91j5fvfq98431h1rk3g9071sk-nixpkgs/nixpkgs/pkgs/stdenv/generic/default.nix:138:14:
while evaluating anonymous function at /nix/store/s94kfkk91j5fvfq98431h1rk3g9071sk-nixpkgs/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:8:1, called from /nix/store/s94kfkk91j5fvfq98431h1rk3g9071sk-nixpkgs/nixpkgs/pkgs/stdenv/darwin/default.nix:84:49:
while evaluating the attribute 'handled' at /nix/store/s94kfkk91j5fvfq98431h1rk3g9071sk-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:213:7:
while evaluating 'handleEvalIssue' at /nix/store/s94kfkk91j5fvfq98431h1rk3g9071sk-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:128:28, called from /nix/store/s94kfkk91j5fvfq98431h1rk3g9071sk-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:214:14:
Package ‘Libsystem-osx-10.11.6’ in /nix/store/s94kfkk91j5fvfq98431h1rk3g9071sk-nixpkgs/nixpkgs/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix:121 is not supported on ‘x86_64-unknown-linux-musl’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.
```
This shouldn't be happening. I have a Linux remote builder setup that should be called to build it. Why doesn't it build on that?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41599
