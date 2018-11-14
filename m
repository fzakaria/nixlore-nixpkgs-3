From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.writeTextDir doesn't allow slashes
Date: Wed, 14 Nov 2018 12:47:50 +0000
Message-ID: <50347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50347
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pkgs.writeTextDir` seems to support passing a path relative to `$out` (containing slashes), at least according to the docs and the example:
```
   * Writes a text file to nix store in a specific directory with no
   * optional parameters available. Name passed is the destination.
   *
   * Example:
   * # Writes contents of file to /nix/store/<store path>/<name>
   * writeTextDir "share/my-file"
   *   ''
   *   Contents of File
   *   '';
   *
```
However, nix complains about invalid character '/' in 'share/my-file'

### Steps to reproduce
```
nix repl '<nixpkgs>'           
Welcome to Nix version 2.1.1. Type :? for help.

Loading '<nixpkgs>'...
Added 9644 variables.

nix-repl> writeTextDir "share/my-file" "foo"
error: invalid character '/' in name 'share/my-file'
«derivation 
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0, NixOS, 18.09.git.9ea650bb5deM (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"home-manager, nixos-19.03pre158246.6141939d6e0"`
 - channels(flokli): `"nixpkgs-19.03pre157960.722fcbbb80b"`
 - nixpkgs: `/home/flokli/.nix-defexpr/channels/nixpkgs`
```
cc @Infinisil, @disassembler

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50347
