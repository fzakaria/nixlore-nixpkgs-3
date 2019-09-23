From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DYLD_LIBRARY_PATH removed when set in the shell.nix
Date: Mon, 23 Sep 2019 00:44:38 +0000
Message-ID: <11171.c533934053@nixpkgs.nixlore.dev>
In-Reply-To: <11171@nixpkgs.nixlore.dev>
References: <11171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11171#issuecomment-533934053
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce it, and suspect it's something else interfering. Trying this:
```
$ nix-shell -E '{ pkgs ? import <nixpkgs> {} }: pkgs.mkShell { DYLD_ = "hello"; }' --run 'echo $DYLD_'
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
hello
```
