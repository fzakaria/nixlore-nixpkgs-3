From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [Demo, RFC] Gentoo-like use-flags
Date: Wed, 20 Feb 2019 22:00:56 +0000
Message-ID: <56110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56110
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What? Why?

With #55129 and following PRs merged nixpkgs can now finally have a working demo implementation of Gentoo-like use-flags of #12877. This is it (well, one of the two, see below).

(Note that I still have some leftovers to #55129, but the current state on master is 90% there already, so this can be demoed now while I have some time to write this.)

Before discussing the technical details, note that the whole point of use-flags is that they cover use cases not covered by overlays and overrides. For instance, it is very hard to maintain a working overlay of headless packages (as `minimal.nix` profile of NixOS dutifully demonstrates, see #29135 for more discussion), but it is almost trivial to make such a thing using use-flags.

#56109 implements "poor man's version" of use-flags by, pretty much, adding `config.common` option (named `config.poorMansUseFlags` there just for fun). It will work, but I feel that merging such an implementation would be unfortunate for several reasons:

- it clashes with use cases of normal `config.*` and overlays,
- there's no consistent naming of `*Support`, `with*`, etc options in nixpkgs,
- using such names produces use-flags with mangled package names.

The only proper way to implement use-flags I'm aware of is to write package expressions using the following idiom:

```nix
{ stdenv, ... }:
{ pulseaudio ? false }:
stdenv.mkDerivation { ... }
```

(See https://github.com/NixOS/nixpkgs/pull/39580#issuecomment-395760219 for an explanation in more words.)

(This idiom also has an advantage of providing a way to turn those use-flags-arguments into NixOS option modules using `lib.setFunctionArgs` if desired, though I don't think such thing is desirable, I think option module should be defined on the top-level similarly to what #39580 wanted to do.)

Anyway, this PR adds all the infra that is needed to implement the latter, better, kind of use-flags and changes everything what needs to be changed for it to work so that the result is a noop.

The main problem there is that calling `callPackage` over an expression of the form

```nix
{ stdenv, ... }: argument: ...
```

can't be distinguished from the above idiom for use-flags automatically, so all such uses have to be patched manually.

A cleaner but currently not very likely solution is to split `all-packages.nix` into trivial and non-trivial parts like #50643 tried to do.

Thoughts?

(Btw, SLNOS adds a second `callPackage` similar to the one in this PR and uses that in `all-packages.nix` where needed, but such an implementation is undesirable in the long run, IMHO.)

# `git log`

- lib: generalize callPackageWith and callPackagesWith, add makeOverridableWithUseFlags

- splice.nix: demo working man's use flags

- treewide: change what needs to be changed to make this work

  In short, `callPackage` now can not be replaced with an `import` with
  some `inherit`s, it's a bit weird w.r.t. functions.

- mpv: make an example use-flag

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.03
- Nix: nix-env (Nix) 2.1.3
- Multi-user: yes
- Sandbox: yes
- NIXPKGS_CONFIG:

```nix
{
  checkMeta = true;
  doCheckByDefault = true;
}
```

# `nix-env -qaP` diffs

- On x86_64-linux: noop
- On aarch64-linux: noop
- On x86_64-darwin: noop

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56110
base-commit: de2bb1094b7213d0604dc1d978dd1edd209c653e
