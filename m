From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introducing mkRustCrate
Date: Wed, 31 May 2017 20:31:28 +0000
Message-ID: <24991.c305308197@nixpkgs.nixlore.dev>
In-Reply-To: <24991@nixpkgs.nixlore.dev>
References: <24991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24991#issuecomment-305308197
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very cool! I think it would be more in line with the rest of nixpkgs and more usable in that context (as opposed to outside the nixpkgs tree) if, instead of using
```
crates = rec {
   foo_0_1_0 = {
      dependencies = [ bar_0_2 baz_0_1_0];
      …
   };

   bar_0_2 = {…};
   baz_0_1_0 = {…};
}
```
each crate was defined as a function of its dependencies, and then the knot was tied later:

```
let foo_0_1_0_ = {bar, baz}:
    { dependencies = [bar baz];
      …
    };

    bar_0_2_ = {…}: {…};
    baz_0_1_0_ = …;
in
rec {
    foo_0_1_0 = foo_0_1_0_ {bar = bar_0_2; baz = baz_0_1_0};
    bar_0_2 = bar_0_2_ {…};
}
```

This would allow to have several version of the same crate with different dependencies, which is necessary when building stuff from more than one Cargo.lock. If the `foo_0_1_0_` functions are defined in separate `.nix` files, then callPackage can make the "linking" part less painful, there's probably a way with a `let … in …` too, but I don't know how.

I think the way forward is to convert the packages that can be built with it to mkRustCrate, and keep buildRustPackages if some packages do need the more advanced features of cargo.
