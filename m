From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freeglut/Haskell problem
Date: Sun, 03 Dec 2017 16:55:07 +0000
Message-ID: <32280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32280
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When developing OpenGL programs under NixOS in Haskell, they give an error message when run.

### Steps to reproduce

Try to build and run a Haskell/OpenGL project, like `https://github.com/turion/sonnendemo`.

```
# git clone https://github.com/turion/sonnendemo.git
# cd sonnendemo
# nix-shell -p mesa mesa_glu freeglut
# cabal install --only-dependencies
# cabal build
# cabal run sonnendemo
Preprocessing library for sonnendemo-0.3.0.0..
Building library for sonnendemo-0.3.0.0..
Preprocessing executable 'sonnendemo' for sonnendemo-0.3.0.0..
Building executable 'sonnendemo' for sonnendemo-0.3.0.0..
Running sonnendemo...
sonnendemo: user error (unknown GLUT entry glutInit)
```

I think `glutInit` should be supplied by `freeglut`. On all other OSes I tried (Windows, Ubuntu), it worked.

## Technical details

```
# nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 1.12pre5732_fd10f6f2, channels(root): "nixos-18.03pre121670.4cbbecc85db", channels(turion): "", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32280
