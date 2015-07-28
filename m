From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update utop and camlp4
Date: Tue, 28 Jul 2015 16:18:54 +0000
Message-ID: <9028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9028
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of `camlp4` in `nixpkgs` causes some problems with `utop` and `async`. A way to reproduce it is:
- Get a shell in the latest `nixpkgs`
```
nix-shell -E 'with import ./. {}; stdenv.mkDerivation (with ocamlPackages_4_02_1; { name = "foo"; buildInputs = [ utop async findlib ]; })' "<nixpkgs>
```
- Run utop
- Check that `#utop_help;;` outputs something
- Load Async: `#require "async";;`
- `#utop_help` doesn't output anything, nor does `#topfind_log`

Just upgrading `camlp4` solves the issue, but I tried to upgrade `utop` first while debugging, so feel free to merge that too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9028
base-commit: 666629f30b0e740c2deb72d5539e9a93ca4ab61e
