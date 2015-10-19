From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow to install nix under custom NIX_STORE_DIR
Date: Mon, 19 Oct 2015 06:32:50 +0000
Message-ID: <10472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10472
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've inspected current one-line installer like this:

```
curl https://nixos.org/nix/install | less
curl -L https://nixos.org/releases/nix/nix-1.10/nix-1.10-x86_64-linux.tar.bz2 | bzcat | tar x
cat nix-1.10-x86_64-linux/install
```

at the top of that file I can see hardcoded `dest="/nix"`

Would it be possible to extend this installer to allow installing it in e.g. `$HOME/nix/`? E.g. allow to run

```
export NIX_DEST=$HOME/nix
curl https://nixos.org/nix/install | sh
```

My use case is ability to run my [dotfiles](http://github.com/gleber/dotfiles) under Travis using their new dockerized environment, which does not support root access.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10472
