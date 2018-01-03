From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim plugin "LanguageClient-neovim" seems to miss dependencies
Date: Wed, 03 Jan 2018 19:24:48 +0000
Message-ID: <33391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33391
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The vim plugin "LanguageClient-neovim" seems to miss a dependency, when installing it via configuration.nix, vim starts with warnings:

```
Error detected while processing /nix/store/ah9najhdvhhh1x0n8lymv3qr9yjag4wq-vimplugin-LanguageClient-neovim-2017-12-05/share/vim-plugins/LanguageClient-neovim/plugin/LanguageClient.vim:
line    8:
E117: Unknown function: yarp#py3
E15: Invalid expression: yarp#py3('LanguageClient_wrapper')
```

[See also](https://github.com/autozimu/LanguageClient-neovim/blob/master/INSTALL.md#30-vim-only)

It seems these are not yet packaged in nixpkgs.

### Steps to reproduce

Install `{ name = "LanguageClient-neovim"; }` in vim customization, then start vim after rebuilding.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.5, NixOS, 18.03pre124015.f59a0f7f1a6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre124015.f59a0f7f1a6"`
 - channels(m): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33391
