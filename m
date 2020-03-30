From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package ruby-debug-ide
Date: Mon, 30 Mar 2020 21:38:23 +0000
Message-ID: <83779.c606265381@nixpkgs.nixlore.dev>
In-Reply-To: <83779@nixpkgs.nixlore.dev>
References: <83779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83779#issuecomment-606265381
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: even faster if you can find some documentation I guess.

The fastest way until someone replies might be to start digging down into the source of bundlerApp.

If it's mkDerivation based, then any extra variables you set in the arguments of bundlerApp should be passed as environment variables, and will be there for the entirety of the build process (modulo and mutations that happen inside of course). I guess this might be easier to test empirically than to dig in the source though.

Furthermore, I think function application binds stronger than `//`, so you're actually merging in the "environment variable" to the result of the function application, which is not what you want. You want it to be merged into the parameters.

You can play in `nix repl` to see whats going on:
```
nix-repl> let f = {...}@args: { inherit args; }; in f ({c = 1;} // { d = 2; }) 
{ args = { ... }; }

nix-repl> let f = {...}@args: { inherit args; }; in (f {c = 1;}) // { d = 2; }
{ args = { ... }; d = 2; }

nix-repl> let f = {...}@args: { inherit args; }; in f {c = 1;} // { d = 2; }   
{ args = { ... }; d = 2; }
```
