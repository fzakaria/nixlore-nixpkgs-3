From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a command_not_found_handler for zsh
Date: Wed, 02 Mar 2016 03:43:24 +0000
Message-ID: <13608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13608
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: 4.5.0-rc3
- System: NixOS 16.03pre76756.885acea (Emu)
- Nix version: nix-env (Nix) 1.11.1
- Nixpkgs version: 16.03pre77568.40c586b
## Describe your issue here

The default /etc/bashrc has a cool function command_not_found_handle().
The equivalent for zshrc should have a function command_not_found_handler().
Note the final letter "r" in the name of the function under zsh, unlike in bash.
See http://zsh.sourceforge.net/Doc/Release/Command-Execution.html for zsh information.
The body of the function could probably be the same as for bash.

Example:
$ sox
### Expected result

The program ‘sox’ is currently not installed. You can install it by typing:
  nix-env -iA nixos.sox
zsh: command not found: sox
### Actual result

zsh: command not found: sox
### Steps to reproduce

Be sure not to have sox installed, or use another uninstalled command instead.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13608
