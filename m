From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Redo: add doc to ghc wrapper
Date: Fri, 17 Jan 2020 22:03:19 +0000
Message-ID: <77523.rc368155022@nixpkgs.nixlore.dev>
In-Reply-To: <77523.rc368105541@nixpkgs.nixlore.dev>
References: <77523@nixpkgs.nixlore.dev> <77523.rc368105541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77523#discussion_r368155022
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -57,6 +57,8 @@ symlinkJoin {
>    # as a dedicated drv attribute, like `compiler-name`
>    name = ghc.name + "-with-packages";
>    paths = paths ++ [ghc];
> +  extraOutputsToInstall = ["doc"];
> +  allowCollisions = true;

I think that's due to buildEnv propagating the dependencies. Not sure how to turn that off. I'd actually prefer to set allowCollisions here regardless because that is what symlinkJoin does by default.

For instance, compare:
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.symlinkJoin {
  name = "test";
  paths = [
    (pkgs.writeTextDir "/share/doc/uuid-types-1.0.3/html/uuid-types.haddock" "a")
    (pkgs.writeTextDir "/share/doc/uuid-types-1.0.3/html/uuid-types.haddock" "b")
  ];
}
```
vs.
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.buildEnv {
  name = "test";
  paths = [
    (pkgs.writeTextDir "/share/doc/uuid-types-1.0.3/html/uuid-types.haddock" "a")
    (pkgs.writeTextDir "/share/doc/uuid-types-1.0.3/html/uuid-types.haddock" "b")
  ];
}
```
