From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Prevent `mkIf`'s from being `//`'d, and co.
Date: Wed, 06 Nov 2019 23:02:02 +0000
Message-ID: <72949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72949
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`mkIf` can be very deceiving, since the following doesn't do what you might expect:
```nix
{
  some.option = {
    foo = "foo";
  } // mkIf cond {
    bar = "bar";
  };
}
```
Because in fact, this results in exactly the same behavior as
```nix
{
  some.option = mkIf cond {
    bar = "bar";
  };
}
```
The assigment to `foo` gets completely ignored! This is because of the implementation of `mkIf`: https://github.com/NixOS/nixpkgs/blob/92216681ccb5b4424bdcab14e0081ba8209a4186/lib/modules.nix#L500-L503

which makes the resulting value in the above example be of the form
```nix
{ _type = "if"; condition = <cond>; content = { bar = "bar"; }; foo = "foo"; }
```
`mkIf` creates an attribute set with some special keys the module system uses to figure out whether it's a `mkIf` and allow lazy evaluation of the condition and contents. So using `//` on these attribute sets makes no sense because the keys don't represent the actual values, but some meta attributes!

This has led to at least one annoying bug in NixOS, see https://github.com/NixOS/nixpkgs/pull/72916. In addition I've seen this a couple times when reviewing NixOS module PRs too.

With this change, doing such mistakes gives the error
```
error: value is a function while a set was expected
```
which admittedly is pretty bad, but any error is better than incorrect behavior that potentially never gets noticed, and this is the only way I could come up with an error being produced at all that doesn't require changing everything.

Now when the user sees this error they have to fix their conditionals by using `mkMerge` which correctly handles this:
```nix
{
  some.option = mkMerge [
    { foo = "foo"; }
    (mkIf cond { bar = "bar"; })
  ];
}
```
This problem can also occur with other such functions like `mkMerge`, `mkOverride` and `mkOrder` combined with `//` or attribute access. This PR will make all of those throw an error when used incorrectly.

See the commits for an explanation of the implementation.

Ping @jtojnar @JohnAZoidberg @worldofpeace @rycee

###### Things done

- [x] Tested that this indeed produces an error for such incorrect assignments
- [x] Made sure that the minimal graphical installer still evaluates
- [ ] Found and eliminated all uses of `mkIf` + `//` (and similar) in nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72949
base-commit: b618df3225b58067bccdf4996c6be370064305e0
