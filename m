From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim_configurable: custom buildInputs not on PATH
Date: Thu, 07 Jun 2018 04:43:13 +0000
Message-ID: <41613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41613
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Maintainer: @lovek323

I want my version of vim_configurable to use [Neoformat](https://github.com/sbdchd/neoformat). Neoformat sends buffer data via stdin to formatters like [shfmt](https://github.com/NixOS/nixpkgs/blob/0f73fef53a97ff68205715d6ab6c0362db95b32f/pkgs/tools/text/shfmt/default.nix#L19). This requires that the formatters be added to the PATH.

When [adding one or more formatters as `buildInputs`](https://github.com/ariutta/dotfiles/blob/6c6d16c5f1b42d975e5e85029007359780dd3b7c/custom/vim/default.nix#L90) via `vim_configurable.overrideAttrs`, the formatters are not added to the PATH. That means Neoformat cannot use them.

(Possibly related to #34340.)

### Steps to reproduce

Install a version of vim_configurable with a custom buildInput, e.g.:
```nix
with import <nixpkgs> { config.allowUnfree = true; };
pkgs.vim_configurable.overrideAttrs (oldAttrs: {
  # NOTE: we don't need to specify the following:
  #   with import <nixpkgs> { config.vim.ftNix = false; };
  # because we specify the same thing here:
  ftNixSupport = false;
  buildInputs = pkgs.vim_configurable.buildInputs ++ [ pkgs.shfmt ];
})
```
Expected: `shfmt` is on the PATH
Actual: it's not

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(andersriutta): `"nixos-17.09.3254.967e40787c5, nixpkgs-18.09pre140705.090b7cc8f1b"`
 - channels(root): `"nixpkgs-18.03pre122585.b212125b541"`
 - nixpkgs: `/Users/andersriutta/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41613
