From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zsh: don't clobber the environment of non-login shells
Date: Sat, 01 Feb 2014 01:50:04 +0000
Message-ID: <1656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1656
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch makes a small change to `/etc/zshenv` so that Zsh doesn't clobber the environment of interactive non-login shells.
## Background

On NixOS, `/etc/zshenv` contains the same user environment settings as `/etc/profile` does for Bash. It also sets up `$HOME/.nix-profile`, `$HOME/.nix-defexpr`, etc. Unlike `/etc/profile`, `zshenv` is loaded with every shell. The NixOS `bashrc` file loads `/etc/profile`, but only when it hasn't already been loaded, so as not to clobber the environment if it's already been set. There is no such protection for `/etc/zshenv`, which is loaded every time.
## Problem

The main problem is that child Zsh shells always have the pristine environment settings, as if invoked as `zsh --login`. In particular, this makes it impossible to use Zsh with `myEnvFun`.
## Solution

`/etc/profile` exports a variable that prevents `/etc/bashrc` from resetting the environment. `/etc/zshenv` already exports a variable to prevent it being loaded twice within the same shell. The solution here exports that variable so that child shells also don't reload `/etc/zshenv`.
## Testing

The user environment is set correctly for local and remote logins. `myEnvFun` also works now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1656
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4
