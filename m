From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Wed, 04 Jan 2017 22:15:10 +0000
Message-ID: <21268.c270502708@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-270502708
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what worries me about trying to all boostrapping with one fixpoint is that in my mind the fix-extend ideom has always been that all used derivations should make it into the final fixed attribute set: i.e. `self` should be used the vast majority of the time, and when `super` is used, the value referenced via `super` should "never be used again". This is irreconcilable with how bootstrapping works right now.

I think we should rename `self` and `super`, into terms which are much more clear.
 - `super` --> `recipes`
 - `self` --> `dependencies`

With the security-update branch, I add another fix-point on top, in order to solve the aliasing issues, by doing the following:
-  `super` --> `recipes`
-  `self` --> `static-dependencies`
- --> `dynamic-dependencies`

The security-update branch would then be able to properly handle re-build of packages which had updates as long as we correctly distinguish between static and dynamic dependencies.

You can use `super` as long as your only goal is to manipulate the recipe of the package.

`self` is indeed the result of the fix-point, and there is only one instance of it.  So we cannot have multiple versions under the same attribute name, but nothing prevents use from having multiple versions under different attribute names.

```
self: super:
{
  stdenvLinux_stage2 = {
     gcc = super.gcc.overrideWith self.stage1;
  };
  stdenvLinux_stage1 = {
     gcc = super.gcc.overrideWith self.stage0;
  };
  stdenvLinux_stage0 = {
  };
}
```

where `overrideWith` function will do what callPackage already did, but replacing all the dependencies with the one found in the other stage.

> Furthermore for cross, different bootstrapping steps come from calling top-level/default.nix in different ways

Which is doable, if we were to bind the name as argument of the stdenv.  Here is a dummy example where the cross stdenv would be a function, which expect its dependencies from another stage.

```
self: super:
{
  crossStdenv_stage0 = base: {
     gcc = super.gcc.overrideWith base;
  };
}
```

```
self: super:
{
  stdenv = self.stdenvCross self.stdenvLinux_stage2;
}
```

This way stdenv adapters are just functions which are taking as argument the stdenv stage with which they should be bootstrapped with.

> I can't get over the feeling that boostraping and customizing are mostly orthogonal concerns

They are orthogonal concerns, but bootstraping is just one form of dependency between packages that we should be able to express as a customization, otherwise this is a failure of the customization interface.
