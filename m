From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh does not source set-environment when run as a non-login shell
Date: Sat, 19 Nov 2016 12:26:14 +0000
Message-ID: <20548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20548
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When running as a non-login shell, zsh never gets the NixOS environment definitions that would let it find most binaries. This breaks things like git (because it can't find git-receive-pack or other helper binaries), and is a problem for running commands over ssh in general when the user you're running those commands as has zsh as their shell.

### Steps to reproduce
- Create a user with `shell = pkgs.zsh`
- From another machine, `ssh user@nix echo \$PATH`
- Observe that (e.g.) `/run/current-system/sw/bin` is not in the `$PATH`

## Technical details
When you log in, zsh executes its system zprofile script, which is in `/nix/store/...zsh-$VERSION/etc/zprofile`. This script in turn enables bash emulation and then sources `/etc/profile`, which sources `/nix/store/...-set-environment`. This latter script is responsible for setting up a whole pile of environment variables, including `$PATH`.

However, when running a command over ssh, this file is not executed; only zshenv is. This means that when logging in from the terminal or over ssh, everything works fine, but non-interactive ssh usage (including implicit use via, e.g., git or rsync) fails because it can't find any commands.

Bash doesn't have this problem because either `/etc/profile` or `/etc/bashrc` will be loaded regardless of how it's invoked, and `/etc/bashrc` sources `/etc/profile` if it hasn't been run already.

The solution is probably for Nix environment setup to be either written to, or sourced from, `/etc/zshenv`, which will be unconditionally executed on all zsh invocations.

* System: `16.09.909.238c7e0 (Flounder)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `"16.09.909.238c7e0"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20548
