From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: 1.7 -> 1.8
Date: Fri, 10 Nov 2017 13:00:57 +0000
Message-ID: <31392.c343467348@nixpkgs.nixlore.dev>
In-Reply-To: <31392@nixpkgs.nixlore.dev>
References: <31392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31392#issuecomment-343467348
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not fair, successful completion of ./configure also depends on various programs and libraries. We just list them as build inputs.

My point is that it means there is no way to automatically migrate (e.g. via hook that checks for `configure.ac`) all Autotools packages to `autoreconf` without breakage. Not that it makes sense to have Autotools in `stdenv` anyway.

> [...], but if you were consistent with the policy that everything should be built from source, you would insist on it.

I have a different stance on the issue: I think that derivations that are not built from source are inferior to derivations that are. This applies to derivations that use configure script blob, but to a lesser degree.

It doesn't mean that all derivations that are not entirely built from source should be expunged from the tree, no, it just means that whenever possible, they should eventually be made to properly build from source, and contributions that help achieve this should be welcome, instead of being frowned upon. Pros of doing that are undeniable, listed above (and in #31236), and roughly match up with pros of building binaries from source, and there are no cons per se other than putting more work into the derivation (in many cases, just one more item in `nativeBuildInputs`).

> Moreover, you require that everyone contributing autotools projects to Nixpkgs should know autoreconfHook.

I'd like to see more new packages to use `autoreconfHook`, yes, but this is not a hard requirement, just as we accept patchelf'd derivations, even for open-source projects, see Rambox (https://github.com/NixOS/nixpkgs/commit/cc04a30b6e14c4a6b2353766c8e22a6e96d30e76). It's about quality, and autoreconfed derivations are just better quality.

And I think it's reasonable to expect that package maintainers know which tools are used to build the package they maintain. When someone contributes a package that uses CMake, we expect that they know how to add `cmake` to `nativeBuildInputs`.

When `autoreconfHook` is not in the derivation, it's just not a 100% complete derivation, as it relies on certain artifacts being prebuilt. Which again, should not stop it from being accepted into the tree.

I think that just `autoreconf` might be more discoverable. If you support the rename, I'd like to open a PR.

> Now, adding autoreconfConf everywhere mostly strengthens the third benefit, but those users should learn about autoreconf anyway.

I don't see how applying a patch that fixes a bug requires user to know anything about the project other than its name, build inputs are completely abstracted away in such case:

```
time.overrideAttrs (old: {
  patches = (old.patches or []) ++ [ ./CVE-2018-10394.patch ];
})
```

They just fetch a patch from Git repo and it's good to go. It's when derivation doesn't use `autoreconf` one might have to figure out why applied patch does not work...

Even if they want to make their own patchset on top of master, I think that most proficient Nix users would just point `src` to master:

```
time.overrideAttrs (old: {
  src = fetchgit { /* ... */ };
})
```

The only reason user might have to learn about `autoreconf` is if it's not specified in `nativeBuildInputs`.

Also, mind that we also might want to apply patches on top of derivation, too.

> Debian wiki says that it eases addition of new platforms unsupported by older configure scripts; it is hard to say if this is applicable to us.

I don't think we should marry Nix to `amd64`. Architectures come and go. Some Autoconf update might add support for some future Arm version, you never know.

Also it's not the only point of using `autoreconf` mentioned in Debian wiki: another one that's important is that these pregenerated configure scripts sometimes have bugs that are fixed in newer Autoconf version. 

> it conflicts with the ideal of simplicity and doing less, or with using an actual release and helping the upstream improve the release process if it's lacking.

I don't believe that it's any more simpler (as in, less entangled, [hats off to Rich Hickey](https://youtu.be/cSwPOpOKr3w?t=1m44s)). If anything, it's on the contrary: using prebuilt artifacts complicates build instructions with package sourcing (i.e. only release versions) and shatters build execution context into multiple steps (upstream developer's machine and Hydra).

Yes, it's some additional work, but often it's just one `autoreconfHook` away, and if not, `autoreconf` will probably tell what's missing.

Also, if doing as little as possible is indeed the ideal that we want to pursue, I think we should look into just shipping whatever binaries upstream has released, and running them via `chrootenv` in FHS-like environment. Or even dropping `/nix/store` entirely and just installing into default paths, as that will cause the least amount of friction between us and upstream.

About helping the upstream: usually upstream doesn't have problems with releases, but what's much more common is that package can't be easily built from source. This most often applies to projects that are not written in C/C++ and use more exotic runtime, or tooling. I think we should try to achieve fully reproducible builds without relying on prebuilt blobs.

For reference, the same package in other distributions:

| Distribution | Source | `autoreconf`? | Derivatives |
| --------------- | --------- | ------------------------- | ----------------- |
| Arch Linux | [PKGBUILD](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/time) | No | Manjaro |
| Debian | [time_1.7-25.1.dsc](http://cdn-fastly.deb.debian.org/debian/pool/main/t/time/time_1.7-25.1.dsc) | Yes | Ubuntu, Mint, ... |
| Fedora | [time.spec#L71](https://src.fedoraproject.org/rpms/time/blob/master/f/time.spec#_71) | Yes | CentOS, RHEL |
| Gentoo | [time-1.7-r3.ebuild](https://github.com/gentoo/gentoo/blob/68497a54fb02f6a0a00846dfb13895f5536a5df9/sys-process/time/time-1.7-r3.ebuild) | Yes |
| OpenSUSE | [time.spec](https://build.opensuse.org/package/view_file/Base:System/time/time.spec?expand=1) | Yes |

This means that the vast majority of Linux users get autoreconfed version of this package, probably in 95%+ percentile.

> Overall, I still think that it is best not to require autoreconfHook from contributors and to use it in a package only with a specific reason (e.g. because ibus configures itself using autoconf; not just in case). 

I'm OK with not requiring `autoreconfHook`, but I'd like to see its use encouraged. I wholeheartedly disagree with using `autoreconfHook` only for some specific reason, because there are multiple reasons to use `autoreconfHook` that apply to any Autotools package.

> Alternatively it seems acceptable when the author of a useful PR also adds an autoreconf hook, or when a PR adds a lot of autoreconf hooks, [...]

I'll take your word for it :-)

> [...], but it is not very nice to ask the author of the PR to add this hook just in case or for the ideal of building from the utmost source

There are actual real benefits in doing that, it results in a more robust and more easily overridable package, it's not just for my gratification :-) 

I don't force anyone to do this job if they don't want to, in this case I've added autoreconf and its dependencies myself, tested and only then commented with an updated derivation at https://github.com/NixOS/nixpkgs/pull/31392#issuecomment-342804674.
