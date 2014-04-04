From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapper package needed for haskell package hint
Date: Fri, 04 Apr 2014 22:13:45 +0000
Message-ID: <395.c39616893@nixpkgs.nixlore.dev>
In-Reply-To: <395@nixpkgs.nixlore.dev>
References: <395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395#issuecomment-39616893
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sample program works just fine for me. I had to replace `Control.Proxy` with `Pipes.Core` because that module's been renamed in recent version of `pipes`. Then I set up my GHC environment:

```
# ~/.nixpkgs/config.nix

let
  haskellEnv = haskellPackages: with haskellPackages; [ pipes hint ];
in
{
  packageOverrides = pkgs:
  {
    ghcDevEnv = pkgs.haskellPackages.ghcWithPackages haskellEnv;
  };
}
```

ran `nix-env -u haskell-env-ghc --always`, updated the Shell environment:

```
NIX_GHC=$(type -p ghc)
if [ -n "$NIX_GHC" ]; then
  eval $(grep export "$NIX_GHC")
fi
```

and executed the example code:

```
$ runhaskell example.hs 
Load SomeModule.hs
Put the Prelude, Data.Map and *SomeModule in scope
Data.Map is qualified as M!
Now we can query the type of an expression
e.g. typeOf M.singleton (f, g, h, 42)
Num t => a -> M.Map ([a1] -> a1, [a2] -> a2, [a3] -> a3, t) a
Observe that f, g and h are defined in SomeModule.hs, but f is not exported. Let's check it...
[Fun "g",Fun "h"]
We can also evaluate an expression; the result will be a string
e.g. eval "M.singleton (f, g, h, 42)"
"3"
Or we can interpret it as a proper, say, int value!
3
This works for any monomorphic type, even for function types
e.g. we interpret \(Just x) -> succ x with type Maybe Int -> Int and apply it on Just 7
8
And sometimes we can even use the type system to infer the expected type (eg Maybe Bool -> Bool)!
False
Here we evaluate an expression of type string, that when evaluated (again) leads to a string
Worked!
that's all folks
```

That works only with `ghcWithPackages`, though. Users of ghc-wrapper will probably still need a wrapper. There's not much we can do about that ... someone has to sit down and write those wrappers for these issues to be fixed. The code in `ghc-mod` might be a good starting point, because it does pretty much the same thing for `ghc-mod` that these other packages would need, too.
