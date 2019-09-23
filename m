From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DYLD_LIBRARY_PATH removed when set in the shell.nix
Date: Mon, 23 Sep 2019 01:09:50 +0000
Message-ID: <11171.c533936002@nixpkgs.nixlore.dev>
In-Reply-To: <11171@nixpkgs.nixlore.dev>
References: <11171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11171#issuecomment-533936002
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I noobed out with my last comment, but I was using an alias which automatically passed `--command zsh`.

For anyone in the future experiencing this problem...
```
$ nix-shell -E '{ pkgs ? import <nixpkgs> {} }: pkgs.mkShell { DYLD_ = "hello"; }' --command 'bash'                   
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
$ echo $DYLD_
hello
$ exit
$ nix-shell -E '{ pkgs ? import <nixpkgs> {} }: pkgs.mkShell { DYLD_ = "hello"; }' --command 'zsh' 
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
dyld: warning, unknown environment variable: DYLD_
$ echo $DYLD_

$
```
... look elsewhere.
