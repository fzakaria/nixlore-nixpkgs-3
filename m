From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Shipping Security Updates
Date: Fri, 06 Nov 2015 22:10:44 +0000
Message-ID: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivations

The way of handling security updates today involves a lot of humans efforts, going from reading the mailing list, to adding lines to the configuration files.

More over, this implies having control over the top-level derivation, which is not always possible with `nix-env`, and `nix-shell`.  This has to be patched inside the current pipeline, as what got made for NixOS.

Also, as the current method for applying security updates is complex, we are only restricting them to a few packages, such as `glibc`, `bash` and `openssl` which are used a lot, but we do not such mechanism for all other packages which have minor security / usability updates such as `firefox`.

As a work-around, today, we offer the option of having a small channel, to get updates from, but this is not a good solution for end-users, as the small channel basically involves recompiling any large project.

More over the current mechanism cannot safely be composed as explained in #4336.
## Goals

This work aims at making it **transparent**, such as security updates are cannot be distinguished from any other updates by the end user.

This work aims at making it **easy**, such that packagers only have to cherry-pick a commit made on master into a security/master branch to let the buildfarm compile and distribute the package against the latest stable branch.

This work aims at making it **fast**, such that the buildfarm in charge of producing pre-compiled versions of the packages will only recompile the packages which are being fixed, against the latest stable branch.  When a user updates, Nix will download from the latest stable channel, with the addition of the recompiled packages, and Nix will patch all the packages depending on the fixed packages.

This new approach is **sane**, as it constructs the patches which have to be apply, without any knowledge of the runtime dependency.  Thus, all the packages patches can be build up-front without having to realize any of the derivations.  This is a big plus to guarantee reproducible builds of the patching mechanism.
## Approach
### Nixpkgs as a pure function

This approach aims at constructing patches based on the Nix expressions of the packages. Thus we have to change the way we evaluate Nixpkgs to reflect the patching mechanism.

This approach is based on the recent modification of #14000 (#9400), which make Nixpkgs behave as a single function with no external inputs.  As the Nix language is pure, the following property holds for Nixpkgs.

```
    fix f == f (fix f)
```

This property means that we can call `f` one extra time on the result of the fix-point without changing the result of the fix-point.  As a consequence, all the packages will keep the same hashes.
### Recompile only fixed packages

This patching mechanism relies on one hypothesis.  This hypothesis is that all packages derivations are expressed in the last evaluation of Nixpkgs, and that dependencies are taken from the previous evaluation of Nixpkgs.

This hypothesis does not hold, as of today, but with the help of a static analysis, we can identify how many times we jump through the Nixpkgs argument before we settle on a derivation, and before we settle on its inputs.

Once this hypothesis is guaranteed, we can change the above expression to

```
    g (fix f)
```

Where `g` is a slightly different version of `f`.  With the above hypothesis, this means that all derivations of packages are taken from `g`, but the dependencies of `g` are taken from `f`.

If `f` is the stable version of Nixpkgs, and `g` is a stable version of Nixpkgs with extra patches.  This implies we will recompile any patched packages of `g`, while keeping the same hashes as `f` for non-patched packages.

At this stage, we have what we expect to let Hydra compile.  Still, this stage does not apply any patches to any of the packages.
### Building patches

To be able to apply patches to the dependencies, we need the equivalent of a fix-point, to evaluate the dependencies, and the dependencies of the dependencies, and so on … In addition to a fix-point, we want to iterate from the maybe-recompiled packages of `g (fix f)`, and iterate over `g` to settle on the patched version of the packages.  We would name this patched version of packages `h`.

To construct patches, we need to know the dependencies of the packages, and which one got updated.

To list the dependencies of a package, we have to rely on some form of introspection, encoded as part of the derivations.  As a first approach I relied on `callPackage`, which would give us a super set of the dependencies, but this has a lot of issues, and left-over packages.  As a second approach, I now rely on the `buildInputs` which are exposed by the derivation, but this has the issue of being a sub-set of the dependencies.  Still, I am confident that we can instrument the default builder to ensure that buildInputs are a super set of the runtime dependencies.

To check for updates, we can compare the `outPath` of 2 derivations.  If the derivations have a different `outPath`, this means that the derivations has a different inputs.  (Note: hash collisions are unlikely, but if this happens we can easily add a dummy environment variable to get a different hash)

Patches are composed of the hashes of the old versions, and the hashes of the new versions.  Making a patch for one derivation, is being able to list the old hashes and associate them with the new hashes.  The hashes are the hashes of the dependencies.

Based on the last hypothesis, looking for the dependencies of `g (fix f)`, will gives us hashes of derivations from `fix f`.  These are our old hashes.

Looking for the new hashes, implies that we have to build packages based on patched versions of the packages, i-e `h`.  Thus if we look for the dependencies of `g h`, we would have our new hashes.

Therefore `h` definition should look like:

```
  h = patch (g (fix f)) (g h);
```

Where `patch` is a function which on a derivation, will take the value of `g (fix f)`, and apply a patch for any of its dependencies which got updated, by substituting the dependencies from `fix f` by dependencies from `h`.

In practice, we also need to feed `fix f` to this `patch` function, as we have to make sure that patches can be applied safely, by ensuring that the `outPath` of the derivation still have the same length.
## Status
- [x] Implement this approach on top of Nixpkgs
- [x] Add test case to ensure that, when the one-application hypothesis holds, we can only recompile fixed packages, and apply patches on the rest of the packages.
- [x] Make a static analysis which reports all violations of the one-application hypothesis.
- [x] `nix-env -f ./. -qaP --drv-path` works when `quickfixPackages` is equal to `defaultPackages`, and does not cause recompilation of existing packages. (Note: nox-review fails to see that we have no recompilation because of violation of the one-application hypothesis)
- [x] Add a test case to verify that `nix-env -f ./. -qaP --drv-path` always works, when `quickfixPackages` is equal to `defaultPackages`.
- [x] Hook the test cases as release blockers of Nixpkgs.

This mechanism is disabled by default, as no `quickfixPackages` are provided yet.  Also, when disabled, this work has no impact.

To avoid to bloat and delay these changes, I would recommend that we merge them as soon as possible, even if the one-application hypothesis does not hold yet, and address any issues reported by the static analysis as follow-up issues.
#### References

NixCon slides: http://nbp.github.io/slides/NixCon/2015.ShippingSecurityUpdates/
NixCon video: https://www.youtube.com/watch?v=RhcKXS00zEE

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10851
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
