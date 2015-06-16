From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Tue, 16 Jun 2015 07:28:26 +0000
Message-ID: <7659.c112320578@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-112320578
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Hmm? I see don't see any top-level `rec { ... }` in all-packages.nix. The tighter fixpoint is almost that however, and I think the current double fix point has basically the same issues as mixing the `rec { ... }` with `self: { ... }`. My commit comes from https://github.com/Ericson2314/nixpkgs/tree/override which slowly starts to override.

@vcunat As I understand it, basic model is this:

``` nix
let
  # vanilla functions should not "see" themselves or overrides will not effect dependencies
  # If one wants to override without effecting dependencies they can just use `//`.
  # Giving them `super` too would also allow them to observe if a package was overridden.
  defaults  = self: { ... };

  # in accordance with above, only "first level" is vanilla follow the dependency graph
  super = defaults self;

  # overrider just uses super when operation does not have fixpoint, e.g.
  # `myPkg = myPkg // { buildInputs = super.myPkg.buildInputs ++ [ optionalDep ] };`
  self = super // overrider self super;
in self
```

What the haskell-ng stuff does (IIUC) is allow one to do:

``` nix
(/*..*/((vanillaPkgs
  .override { overrider = self: super: { ... }; })
  .override { overrider = self: super: { ... }; })
# ..
  .override { overrider = self: super: { ... }; })
```

Which is pretty magical :). But the final value is exactly what you would get if you defined `overrider` in my first code listing as the composition of all the `overrider`s in my second code listing.

@everybody

My hope would be to have all-packages just contain the big defaults function, a second file do the fix point magic a la haskell-ng, and a third file add the config from ~/.config or wherever as the "first override" as that is a rather impure operation and it would be nice to have access an unconfigured nixpkgs.
