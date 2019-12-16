From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix utilities not passing command line arguments to derivations that use lib.setFunctionArgs
Date: Mon, 16 Dec 2019 20:10:55 +0000
Message-ID: <73765.c566222832@nixpkgs.nixlore.dev>
In-Reply-To: <73765@nixpkgs.nixlore.dev>
References: <73765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73765#issuecomment-566222832
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trevorcook Note that `lib.setFunctionArgs` is a nixpkgs abstraction, and not something that is built-in into Nix. So it is kinda expected that `nix-build` CLI doesn't understand it.

It can only understand `builtins.*` and `__functor` stuff (with caveats).

But there is another issue. `builtins.functionArgs` and `lib.functionArgs` are not the same. I'd even say, it is unfortunate name clash. See below:
```
   # let's define a function...
nix-repl> f = { arg1 }: arg1

   # .. and some attrset we'll use as an argument to that function
nix-repl> args = { arg1 = "hello"; }

   # also, let's create a functor from that stuff, for further experiments
nix-repl> f2 = lib.setFunctionArgs f args

   # now we can state a law: f x = f2 x where x is polymorphic to { arg1 }
nix-repl> f { arg1 = "hello world"; }
"hello world"
nix-repl> f2 { arg1 = "hello world"; }
"hello world"

   # but at same time, builtins.functionArgs f   !=  builtins.functionArgs f2
   # even more, lib.functionArgs f   !=  lib.functionArgs f2
nix-repl> lib.functionArgs f
{ arg1 = false; }

nix-repl> lib.functionArgs f2     
{ arg1 = "hello"; }
```
