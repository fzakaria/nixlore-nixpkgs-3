From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ksshaskpass not working with emacs anymore
Date: Fri, 29 Jun 2018 14:27:45 +0000
Message-ID: <42774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42774
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I push to GitHub from Emacs using Magit, I need to provide my username and password/token. It used to work so that the first time ksshaskpass (or maybe kwallet, a bit confused about these) asks for these and then it stores those and never asks them again. However, in recent nixos-unstable this has broken: Emacs asks for the credentials at the bottom of the window. And there's the following error:
```
This application failed to start because it could not find or load the Qt platform plugin "xcb" in "".
```
Apparently it tried to show the dialog but failed.

Everything works fine from Konsole. It's just that inside Emacs it's broken.

Could this perhaps be related: https://github.com/NixOS/nixpkgs/commit/bc490a4b3f48a3667c206869c5cc15056149d6c1#diff-54c383cb8200c1620a194337a37c061e

Or what could be the reason?

### Steps to reproduce

On KDE, use Emacs+magit to push something to GitHub so that it asks for username and password. It should use ksshaskpass/kwallet but it doesn't. It works from the terminal.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.09.git.a8c7103 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42774
