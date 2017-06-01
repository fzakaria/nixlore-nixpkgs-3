From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introducing mkRustCrate
Date: Thu, 01 Jun 2017 07:06:54 +0000
Message-ID: <24991.c305407755@nixpkgs.nixlore.dev>
In-Reply-To: <24991@nixpkgs.nixlore.dev>
References: <24991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24991#issuecomment-305407755
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand your question (I think cargo avoids having indirect dependencies with different versions for one crate), but here is an example of how it eliminates duplication in the case where we are introducing derivations for two different crates, foo and toto. The Cargo.lock files of foo and toto look like this:
```
foo 0.1.0 ---dep---> bar 0.2 ---dep---> baz 0.2
toto 0.1.0 ---dep---> titi 0.3 ---dep---> baz 0.1
toto 0.1.0 ---dep---> bar 0.2 ---dep---> baz 0.1
```
This is typically the case if titi depends on baz 0.1 and all other dependencies are '*' and get resolved to the latest version.

Then you would have:
```
let
  foo_0_1_0_ = {bar}: {…; dependencies = [ bar ]; …};
  toto_0_1_0_ = {titi, bar}: {…; dependencies = [ titi bar ]; …};
  let bar_0_2_ = {baz}: {…; dependencies = [ baz ];…};
  let baz_0_1 = {…};
  let baz_0_2 = {…};
in
rec {
   foo_0_1_0 = foo_0_1_0_ { bar = bar_0_2 };
   toto_0_1_0 = toto_0_1_0_ { bar = bar_0_2_ {baz = baz_0_1} };
   bar_0_2 = bar_0_2_ { baz = baz_0_2 };
   inherit baz_0_1 baz_0_2;
}
```

Again, the function calls in the 'rec {}' can be made less verbose through `callPackage`.

Note that this does not bring anything from the point of view of nix avoiding recompilations (your solution is already as good as possible from that point of view), it just makes the code cleaner for a *collection* of packages.
