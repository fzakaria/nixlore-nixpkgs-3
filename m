From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python develop mode in mkShell ? and add warning over shellHook
Date: Mon, 18 Feb 2019 08:04:10 +0000
Message-ID: <55990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55990
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I used to be adept of develop mode on ubuntu. I overrode the shellHook of a python package (a few months ago) and realized it removed the develop mode.
Shouldn't we add a trace/warning when shellHook is overriden here:
pkgs/development/interpreters/python/build-python-package-setuptools.nix
That would help prevent this kind of scenario.

Also I wonder how I can run the develop mode within a mkShell ? Like I want to pass a custon neovim etc for just that environment.  I suppose I should let the python derivation believe it's in a nix-shell but how can I do that ?


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55990
