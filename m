From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Tue, 27 Feb 2018 16:16:36 +0000
Message-ID: <24717.c368933776@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-368933776
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be nice to fix the actually `derivation` function in nix itself too (or patch it up in `mkDerivation` as I suggested earleir) so that the individual output attributes have `meta.outputsToInstall` set to themselves so you can install them with `nix-env`.

For example, using `nix-repl`
```
$ nix-repl
Welcome to Nix version 1.11.13. Type :? for help.
nix-repl> :a import <nixpkgs> { }
Added 8292 variables.
nix-repl> tmux.outputs
[ "out" "man" ]
nix-repl> tmux.meta.outputsToInstall
[ "out" ]
nix-repl> tmux.man.meta.outputsToInstall
[ "out" ]
```
`tmux.man.meta.outputsToInstall` really should be `[ "man" ]` (or maybe even `[ "out" "man" ]`).
