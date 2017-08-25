From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add some `lib` helpers
Date: Fri, 25 Aug 2017 20:45:51 +0000
Message-ID: <28574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28574
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I wrote some stuff that might be useful for `lib`, but don't have time to write a proper PR, so I'm just throwing these in an issue to deal with later.

```nix
lib // {
  forceDeep = x: builtins.deepSeq x x;

  strings = lib.strings // {
    # for those of us who write haskell :)
    intercalate = str: list: lib.concatMapStringsSep str (x: x) list;
  };

  lists = lib.lists // (
    with {
      foldToFold1 = fold: (f: list: (
        assert builtins.length list > 0;
        with {
          mlist = builtins.map (x: { v = x; }) list;
          merge = a: b: (
            if a != null
            then (if b != null then { v = f a.v b.v; } else a)
            else (if b != null then b                  else null));
        };
        (fold merge null mlist).value));
    };

    {
      foldr1  = foldToFold1 lists.foldr;
      foldl1  = foldToFold1 lists.foldl;
      foldl1' = foldToFold1 lists.foldl';
    });

  types = lib.types // {
    # this is different from types.enum insofar as it can accept a list of types,
    # rather than a list of values
    #
    # instead of folding types.either, this should really be implemented as its own
    # type, with a proper (readable) description and such
    oneof = list: (
      assert lib.isList list;
      # assert lib.all lib.isOptionType list;

      if lib.length list > 0
        then lists.foldr1 lib.types.either list
        else throw "lib.types.oneof: empty list");

    # unfortunately this will error without a backtrace
    # if the given regular expression is not syntactically valid
    matching = rx: type: (lib.types.addCheck type (str:
      assert builtins.isString str;
      (builtins.match "^${rx}$" str) != null));
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28574
