From: "jsamsa" <jsamsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sympow breaks nixpkgs/unstable
Date: Thu, 26 Apr 2018 20:26:10 +0000
Message-ID: <39571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39571
X-GitHub-Login: jsamsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
after updating nixpkgs-unstable, sympow error blocks nix-env -i nix-repl and nix-env -i hello. I assume it breaks installation of any package. nix-shell -p nix-repl works fine though. 

### Steps to reproduce
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable

$ nix-channel --update
...

$ nix-env -i nix-repl
error: undefined variable ‘placeholder’ at /nix/store/i8ysmk0m878mcshl73kcx36cw1a0niw3-nixpkgs-18.09pre138003.355d39c02c5/nixpkgs/pkgs/development/libraries/science/math/sympow/default.nix:38:17

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(jsamsa): `"nixpkgs-18.09pre138003.355d39c02c5"`
 - channels(root): `"nixpkgs-18.09pre138003.355d39c02c5"`
 - nixpkgs: `/Users/jsamsa/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39571
