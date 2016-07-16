From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux module's `keyMode` option changes standard key-bindings without warning
Date: Sat, 16 Jul 2016 01:16:24 +0000
Message-ID: <16999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16999
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `tmux` NixOS module describes [(1)](https://github.com/NixOS/nixpkgs/blob/5404595b55eeefae69f2952a34dfc70e32523060/nixos/modules/programs/tmux.nix#L115) its `programs.tmux.keyMode` configuration option as:

> VI or Emacs style shortcuts.

From that description, I supposed that it would set the normal tmux options for using Vi-like or Emacs-like key-commands (`mode-keys` and `status-keys`). It does do that [(2)](https://github.com/NixOS/nixpkgs/blob/5404595b55eeefae69f2952a34dfc70e32523060/nixos/modules/programs/tmux.nix#L27-L28), but it also sets additional, undocumented key-bindings [(3)](https://github.com/NixOS/nixpkgs/blob/5404595b55eeefae69f2952a34dfc70e32523060/nixos/modules/programs/tmux.nix#L30-L40), including some that override the standard bindings of `<prefix>l` (go to previous window) and `<prefix>L` (go to previous session).

While I confess I was remiss in not confirming my supposition and using the `keyMode` option without first fully comprehending its effects, I might suggest that either the changes it makes to key-bindings be documented in the option's description, or those changes be given their own configuration option.
## Technical details
- System: NixOS `16.09pre85931.125ffff (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.09pre85931.125ffff"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16999
