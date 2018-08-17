From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New lib.makeFullPerlPath function
Date: Fri, 17 Aug 2018 22:16:14 +0000
Message-ID: <45260.c414001582@nixpkgs.nixlore.dev>
In-Reply-To: <45260@nixpkgs.nixlore.dev>
References: <45260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45260#issuecomment-414001582
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a faster and more error-proof version of your function:
```nix
{
  makeFullPerlPath = deps: let
    getPropagated = pkg: if pkg == null then [] else
      [ pkg ] ++ concatMap getPropagated pkg.propagatedBuildInputs;
    closure = unique (concatMap getPropagated deps);
  in makePerlPath closure;
}
```
Notably it doesn't add everything twice (your `++ dep.propagatedBuildInputs`) and it doesn't require `flatten` (I used `concatMap` instead).

However, a more powerful version of this function is actually already implemented in nixpkgs! Notably `closePropagation` defined in `deprecated.nix` (it should probably be moved out of that file, ping @Profpatsch @nbp):
https://github.com/NixOS/nixpkgs/blob/9baaa51c969816d067ced40f869c23aa8d5b1667/lib/deprecated.nix#L227-L229

With some quick testing, `closePropagation` is faster and more memory efficient than the function I defined above. Here are the details of my tests:
```nix
with import <nixpkgs> {};
with lib;
rec {


  makeFullPerlPath = deps: let
    getPropagated = pkg: if pkg == null then [] else
      [ pkg ] ++ concatMap getPropagated pkg.propagatedBuildInputs;
    closure = unique (concatMap getPropagated deps);
  in makePerlPath closure;

  makeFullPerlPath' = deps: makePerlPath (closePropagation deps);

  deps = with perlPackages; [
    AnyEventHTTP AnyEventRabbitMQ XMLSAXWriter X11XCB Appperlbrew
    CacheMemory CatalystAuthenticationStoreHtpasswd AlienWxWidgets
    ack AppCLI AppCmd FileTouch PerlIOeol pcscperl
  ];

  count = length (closePropagation deps);

  simple = makeFullPerlPath deps;
  closeProp = makeFullPerlPath' deps;

}
```
```bash
$ nix-instantiate --eval -A count
190
$ NIX_SHOW_STATS=1 nix-instantiate --eval -A simple
# Results below
$ NIX_SHOW_STATS=1 nix-instantiate --eval -A closeProp
# Results below
```
```diff
simple                                          closeProp

time elapsed: 0.482657                          time elapsed: 0.380315
size of a value: 24                             size of a value: 24
size of an attr: 24                             size of an attr: 24
environments allocated count: 658868            environments allocated count: 321723
environments allocated bytes: 17552664          environments allocated bytes: 9486104
list elements count: 649415                     list elements count: 687801
list elements bytes: 5195320                    list elements bytes: 5502408
list concatenations: 20738                      list concatenations: 25783
values allocated count: 1911160                 values allocated count: 870080
values allocated bytes: 45867840                values allocated bytes: 20881920
sets allocated: 89528 (32138080 bytes)          sets allocated: 89721 (32149632 bytes)
right-biased unions: 32350                      right-biased unions: 32350
values copied in right-biased unions: 965686    values copied in right-biased unions: 965686
symbols in symbol table: 49768                  symbols in symbol table: 49817
size of symbol table: 1212668                   size of symbol table: 1213172
number of thunks: 890635                        number of thunks: 636379
number of thunks avoided: 810321                number of thunks avoided: 554145
number of attr lookups: 236336                  number of attr lookups: 235995
number of primop calls: 524411                  number of primop calls: 266277
number of function calls: 619451                number of function calls: 279759
total allocations: 100753904 bytes              total allocations: 68020064 bytes
current Boehm heap size: 402915328 bytes        current Boehm heap size: 402915328 bytes
total Boehm heap allocations: 126684800 bytes   total Boehm heap allocations: 83332928 bytes
```
In short: For 190 dependencies, `closePropagation` is about 20% faster and needs about 35% less memory. And this will be better the more dependencies there are.

So this function should really be implemented with a simple
```nix
{
  makeFullPerlPath = deps: makePerlPath (closePropagation deps);
}
```
