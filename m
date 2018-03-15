From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Why doesn't overrideAttrs preserve passthru?
Date: Thu, 15 Mar 2018 08:35:22 +0000
Message-ID: <36987.c373299598@nixpkgs.nixlore.dev>
In-Reply-To: <36987@nixpkgs.nixlore.dev>
References: <36987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36987#issuecomment-373299598
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not actually `overrideAttrs` which is the problem but how the kernel expression is written. Typically the problem is modifying the result of `mkDerivation` in some way which causes problems with `overrideAttrs`. E.g. try:

`test1.nix`:
````
{ stdenv }:

stdenv.mkDerivation {
  buildCommand = ''echo foo'';
  passthru.foo = 1;
}
````

`test2.nix`:
````
{ stdenv }:

(stdenv.mkDerivation {
  buildCommand = ''echo foo'';
  passthru.foo = 1;
}) // { foo = 2; }
````

`test0.nix`:
````
with import <nixpkgs> {};
rec {
  test1 = callPackage ./test1.nix {};
  test1' = test1.overrideAttrs (attrs: { buildCommand = ''echo bar''; });
  test2 = callPackage ./test2.nix {};
  test2' = test2.overrideAttrs (attrs: { buildCommand = ''echo bar''; });
}
````

And nix-repl:
````
Loading ‘test0.nix’...
Added 4 variables.

nix-repl> test1.foo
1

nix-repl> test1'.foo
1

nix-repl> test2.foo
2

nix-repl> test2'.foo
1
````
