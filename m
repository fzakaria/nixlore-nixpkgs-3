From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /etc/zshrc overrides environment variables like HISTFILE with "history defaults"
Date: Fri, 12 Jan 2018 19:14:12 +0000
Message-ID: <33797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33797
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If you set `HISTFILE` variable in `~/.zprofile` it will be overriden by `/etc/zshrc`. You could instead use `~/.zshrc` to set the `HISTFILE` variable but I don't think that's where it belongs to.

I would suggest

1. either we remove [these](https://github.com/NixOS/nixpkgs/blob/release-17.09/nixos/modules/programs/zsh/zsh.nix#L152-L157) "history defaults" from `/etc/zshrc` because I don't see any reason why NixOS should not simply use the ZSH defaults of these variables.

2. Or we move those "history defaults" from `/etc/zshrc` to `/etc/zprofile`.

### Steps to reproduce

Set `HISTFILE` variable in `~/.zprofile` and watch it being overriden by `/etc/zshrc`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33797
