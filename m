From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs: refactor needless quoting of homepage meta attribute
Date: Thu, 03 Aug 2017 09:04:21 +0000
Message-ID: <27809.c319912151@nixpkgs.nixlore.dev>
In-Reply-To: <27809@nixpkgs.nixlore.dev>
References: <27809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27809#issuecomment-319912151
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x:x` vs `x: x`:
```
nix-repl
Welcome to Nix version 1.11.13. Type :? for help.

nix-repl> id = x:x

nix-repl> id' = x: x

nix-repl> id 1
error: attempt to call something which is not a function but a string, at (string):1:1

nix-repl> id
"x:x"

nix-repl> id' 1
1

nix-repl> id'
«lambda»
```
