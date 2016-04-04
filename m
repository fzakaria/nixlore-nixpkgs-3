From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.trivial: add a new importJSON function
Date: Mon, 04 Apr 2016 11:22:49 +0000
Message-ID: <13552.c205250609@nixpkgs.nixlore.dev>
In-Reply-To: <13552@nixpkgs.nixlore.dev>
References: <13552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13552#issuecomment-205250609
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Off-topic.** TL;DR: composition of functions is a nice thing, but currently I can't see enough use cases in nixpkgs to be worth of action. (If it was, I would open an issue, but this way I didn't know where to post instead.)

Composition is associative and it's useful in some programming styles (e.g. in shells). We can't have a similar (infix) _operator_ without changing nix, I think, but we could use lists, as you suggest:

``` nix
let # to fix highlighting
  applyList = fold (f: g: x: f (g x)) (x: x);
  # so instead of haskell's: fun call 1 . fun call 2 . fun call 3 $ point
  # we might use             applyList [ (fun call 1) (fun call 2) (fun call 3) ] point

# that would give
  importJSON = applyList [ builtins.fromJSON builtins.readFile ];
# instead of
  importJSON = path: builtins.fromJSON (builtins.readFile path);

# maybe better use case, but a completely singular one
  top-level = fix' ( applyList (map extends [ customOverrides stdenvOverrides /*...*/ ]) (self: {}) )
  # ^ it's likely I've got some bug on this line
```
