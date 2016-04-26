From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hipchat is missing libstdc++.so.6
Date: Tue, 26 Apr 2016 21:05:42 +0000
Message-ID: <15013.c214886027@nixpkgs.nixlore.dev>
In-Reply-To: <15013@nixpkgs.nixlore.dev>
References: <15013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15013#issuecomment-214886027
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you need `stdenv.cc.cc.lib`.

Oh, yeah - of course. I was lead astray due to a sill mistake while using `nix-repl`:
```
~/src/nixpkgs (master) λ nix-repl
Welcome to Nix version 1.11.2. Type :? for help.

nix-repl> :l <nixpkgs>
Added 6149 variables.

nix-repl> stdenv.cc.cc.outputs
[ "out" "info" ]

nix-repl>

~/src/nixpkgs (master) λ nix-repl
Welcome to Nix version 1.11.2. Type :? for help.

nix-repl> :l .
Added 6249 variables.

nix-repl> stdenv.cc.cc.outputs
[ "out" "lib" "man" "info" ]
```
