From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nesting callPackages twice seems to break overrides
Date: Sun, 09 Sep 2018 15:57:38 +0000
Message-ID: <46431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46431
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this in the only instance I've seen of this problem yesterday. It's in `master` right now but I'll probably be removing the nestedness soon so here's a commit where this works: 667e54bdb094dc34e3d4528fba0a0d484a8fd673.

Now:
https://github.com/NixOS/nixpkgs/blob/667e54bdb094dc34e3d4528fba0a0d484a8fd673/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix#L1-L4

The function clearly accepts a `python` argument. Now fire up `nix repl` and try it out:

```
$ git rev-parse HEAD
667e54bdb094dc34e3d4528fba0a0d484a8fd673
$ nix repl .
Welcome to Nix version 2.0.4. Type :? for help.

Loading '.'...
Added 9393 variables.

nix-repl> darwin.swift-corelibs.corefoundation.override { python = python; }
error: anonymous function at nixpkgs/pkgs/os-specific/darwin/swift-corelibs/default.nix:1:1 called with unexpected argument 'python', at nixpkgs/lib/customisation.nix:124:65
```

Note that it appears to be trying to pass the `python` into the middle layer, not the actual derivation. I haven't had a chance to debug yet but I wanted to record this so we don't forget about it.

cc @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46431
