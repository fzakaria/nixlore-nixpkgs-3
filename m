From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdb: Needs codesigning to work on darwin, which clashes with immutability
Date: Thu, 18 May 2017 23:41:10 +0000
Message-ID: <17406.c302570292@nixpkgs.nixlore.dev>
In-Reply-To: <17406@nixpkgs.nixlore.dev>
References: <17406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17406#issuecomment-302570292
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One fix that short term fix that should work is:
```
mkdir -p ~/.local/bin
cp $(nix-build '<nixpkgs>' -A gdb)/bin/gdb ~/.local/bin/gdb
codesign -s gdbcert ~/.local/bin/gdb
export PATH="$HOME/.local/bin:$PATH"
```
Everything in gdb is absolute so it's fine to move it other places.
