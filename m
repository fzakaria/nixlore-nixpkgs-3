From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs: introduce `package-list.nix` and `trivialPackages` stage
Date: Thu, 22 Nov 2018 13:03:27 +0000
Message-ID: <50643.c441024476@nixpkgs.nixlore.dev>
In-Reply-To: <50643@nixpkgs.nixlore.dev>
References: <50643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50643#issuecomment-441024476
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an import that doesn't get accessed at all? Because I don't see how an access wouldn't create an attrset of thunks.

`pkgs/top-level/default.nix`, basically:

```
  allPackages = newArgs: import ./stage.nix ({
    inherit lib nixpkgsFun;
  } // newArgs);


  boot = import ../stdenv/booter.nix { inherit lib allPackages; };

in boot stages
```

`pkgs/stdenv/booter.nix` then evaluates `allPackages` a bunch of times to bootstrap `stdenv`, each eval of that imports `stage.nix` and then evaluates the result as a function on that `... // newArgs` argument.

Here goes the important bit.

The body of the function defined in `stage.nix` imports `all-packages.nix`. Since `allPackages` gets evaluated multiple times, `stage.nix` function gets evaluated multiple times, which re-imports `all-packages.nix` multiple times (which is easy to check by adding a `trace` there).

But if you move that import of `all-packages.nix` from `stage.nix` to `default.nix` (kinda like I did with `packageList`) you will actually loose performance because nix will have to keep two copies of it in memory while applying arguments evaluating the package set: one for the initial cached version it can't GC because it's cached, and another one for the evaluation of the function `all-packages.nix` contains.

With `packageList` there's no such issue, it's not a function, it's an attrset of paths. And converting larger chunks of `all-packages.nix` to `package-list.nix` will produce larger difference in performance.

I do need to measure more stuff, though, like I have a feeling that adding some tactical `deepSeq` there might produce an even better result.
