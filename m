From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: On `environment.systemVariables`
Date: Sun, 15 Jun 2014 19:00:05 +0000
Message-ID: <2953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2953
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that #2692 had an _undesirable_ side-effect: previously it was enough to restart the shell after the environment was updated (e.g. `nixos-update switch`) but now a relogin is required.
- We should get back to the old behaviour when environment variables are exported by shell.

Also that's a good chance to reorganise that part of code. I think it might be better to prepare an attrset with all the variables intercalated with `:` in `shell-environment.nix` without the actual `export` statements and then have functions that translate the attrset into shell's syntax for exporting variables (`export foo=bar` for bash and co, zsh included; `setenv foo bar` for csh; etc).
- We still want some variables exported after `sudo`, and preserving them in `sudoers` is not an option, as _preserving_ variables as opposed to _resetting_ them to system-defaults might have security implications.

So I propose the following: append `systemVariables` to `variables` for the purpose of shell initialisation **and** have `systemVariables` set by `pam_env` in `sudo` PAM module. As far as I can tell it's the only sane way to set some environment variables for `sudo`. `sudo` PAM session is reinitialised on every invocation, so that's acceptable.

`sudo` is the only case fixed by #2629 I'm aware of. If there are others, please, let me know and we'll try to come up with a more flexible solution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2953
