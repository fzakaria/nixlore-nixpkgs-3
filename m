From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim broken by recent (stdenv?) refactoring in master
Date: Thu, 21 Nov 2019 22:35:58 +0000
Message-ID: <73887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73887
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building neovim doesn't work anymore.

**To Reproduce**
Checkout nixpkgs.git master branch, commit 5d90f051b00414a3f52a58ed608ab455c2d235fd (latest as of now), then build:

```
$ nix-build -A neovim
these derivations will be built:
  /nix/store/2327mmims9ypfc5vlzrz6jc0yzy302nw-luajit-2.1.0-beta3-env.drv
  /nix/store/bqfdw88nc4xp9aaj59smblbi098w2j5d-neovim-ruby-env.drv
  /nix/store/i9l40vp8mw2vb7w1qi4ba8j808nsz18p-neovim-unwrapped-0.4.2.drv
  /nix/store/lmd62dfwj729fbmxj3gx7hv4yy69j88b-python-2.7.17-env.drv
  /nix/store/qb4qmq5l36k9dgir1hqjlc8llpzj1h2w-python3-3.7.5-env.drv
  /nix/store/nyf3avymprn7wm0can324s2nfdxs6yvc-neovim-0.4.2.drv
building '/nix/store/bqfdw88nc4xp9aaj59smblbi098w2j5d-neovim-ruby-env.drv'...
building '/nix/store/lmd62dfwj729fbmxj3gx7hv4yy69j88b-python-2.7.17-env.drv'...
building '/nix/store/qb4qmq5l36k9dgir1hqjlc8llpzj1h2w-python3-3.7.5-env.drv'...
building '/nix/store/2327mmims9ypfc5vlzrz6jc0yzy302nw-luajit-2.1.0-beta3-env.drv'...
created 16 symlinks in user environment
created 16 symlinks in user environment
/nix/store/wpi89y86krq9rbvwcbx0hc36ibp5d0v7-stdenv-linux/setup: line 320: [@]: bad substitution
builder for '/nix/store/2327mmims9ypfc5vlzrz6jc0yzy302nw-luajit-2.1.0-beta3-env.drv' failed with exit code 1
cannot build derivation '/nix/store/i9l40vp8mw2vb7w1qi4ba8j808nsz18p-neovim-unwrapped-0.4.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nyf3avymprn7wm0can324s2nfdxs6yvc-neovim-0.4.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nyf3avymprn7wm0can324s2nfdxs6yvc-neovim-0.4.2.drv' failed
```

**Expected behavior**
Building neovim should succeed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73887
