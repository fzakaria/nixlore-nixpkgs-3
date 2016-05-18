From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tmux module: add additional variables for configuring tmux
Date: Wed, 18 May 2016 11:32:37 +0000
Message-ID: <15534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15534
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `tmux` is actually configurable instead of just having the user stick a bunch of raw text into a variable.

All the defaults follow upstream, so if you don't configure anything, you get the same behaviour as always.

2 more changes:
- we stick the bash completion file in `share/bash-completion/completions` instead of under `/etc`
- we wrap the tmux binary, so that sockets are stored under `/run` instead of `/tmp`
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15534
base-commit: 29644950d4786eb2bc9b28719b6ce0e652077675
