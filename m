From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Sat, 24 Mar 2018 14:32:06 +0000
Message-ID: <37252.c375893539@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#issuecomment-375893539
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, to address this documentation issue, maybe you can send me one question at a time, and I will do my best to answer them. Then we can later reuse this log of question to make an FAQ or a proper documentation.

That seems like a good way to improve the module system.

##### Basic difference

> However, what I know is that the types-simple system is quite similar to what we used to have the early days of NixOS modules:

It is similar for scalar values, but it differs in that it 1) already contains merging logic and 2) doesn’t introduce a small set of axiomatic types.

The best example is the list or attributes of type, `loaOf`. It introduces a [quite complex merging logic](https://github.com/NixOS/nixpkgs/blob/0e333688cea468a28516bf6935648c03ed62a7bb/lib/types.nix#L114) to achieve the combination and keep good error messages, while in `types-simple` you’d just say `t: union [  (list t) (attr t) ]`. Union is an axiomatic type.
You could also do `t: union [ (list t) (product { foo = t; bar = string; }) ]` and get a complex nested type with maximally local error messages, no further work required.

The axiomatic types in `types-simple` are: `scalar` (non-nested types), `recursive` (lists and attrsets), `productOpt` (attrsets with differently typed (potentially optional) fields), `sum` (a tagged union) and `union` (an untagged union, which makes handling more difficult).

##### `checkType` for the module system

The question I’m most interested in (and that has the most value for uses like e.g. `check-meta.nix`):
How would an implementation of `checkType` look like in the current module system?

`checkType` in `types-simple` has the following properties:
* It takes a type `t` as first argument
* It takes a value `v` as second argument
* It returns `{}` if `v` is in the set of possible values of `t`
* It returns a localized error message for the parts of `v` that do not match their respective parts of `t` (which is a quite informal way to put it, I know)
  * I have [a big collection of tests](https://github.com/Profpatsch/nixpkgs/blob/85f28ffbb6089d0c0905606795ad27ac54118b1c/lib/tests/types-simple.nix) that give an overview of what errors are returned on mismatches
  * One example:
    ```nix
    (checkType
      (attrs (attrs (list int)))
      { foo.bar = 42;
        foo.baz = [ 12 "foo" {} ]; })

    ==
    { foo.bar = { should = "list of integer"; val = 42; };
      foo.baz = {
        "1" = { should = "integer"; val = "foo"; };
        "2" = { should = "integer"; val = { }; };
     }; }
    ```

It should be noted that `checkType`’s [implementation only has to concern itself with the axiomatic types](https://github.com/Profpatsch/nixpkgs/blob/85f28ffbb6089d0c0905606795ad27ac54118b1c/lib/types-simple.nix#L92) and is thus pretty small and can easily be implemented again with some other type checking logic, should the need arise. For example a function `checkTypePredicate` can be written that just returns `true` or `false`. Or a checker that can annotate with some kind of position.
