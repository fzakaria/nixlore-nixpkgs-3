From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sat, 23 Feb 2019 03:46:34 +0000
Message-ID: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What?

This patchset does two things:

- firstly, it checks types and produces defaults for `config` attribute (aka `nixpkgs.config`),

- secondly, it introduces Gentoo-like use-flags of #12877 for the cheap on top of that.

The first part is inspired by and is similar to #43672 by @matthewbauer (but it is simpler than #43672 module-mechanics-wise and less comprehensive option-wise, that latter part and removal of `or false` from `config\..* or false` and similar is left for future work if this gets merged).

The second part is inspired by #56109 by me and https://github.com/NixOS/nixpkgs/pull/56110#issuecomment-465906622 by @danbst, and is similar in function to #39580 by @matthewbauer (but it doesn't use overlays, which makes this very cheap (this patchset is unnoticeable in metrics, the impact of ~0.02% on allocations and something unmeasurable on eval time), and without `pkgs` scope pollution with any new attributes).

# Why?

See commit messages below, #43672, #12877, #39580.

# `git log`

- pkgs/top-level/stage.nix: don't override `overlays` and `config` in `nixpkgsFun`

  `nixpkgsFun` already sets them. The next patch will also make
  `nixpkgsFun` use the original `config` while `stage.nix` will get the
  processed one. Mixing them up can cause unexpected errors.

- pkgs/top-level: check types of nixpkgs.config

  This patch simply introduces a plain simple NixOS module and passes
  `nixpkgs.config` through it via `evalModules` (with some temporary hackery to
  passthru undefined options).

- lib: add `extra` property to `mkOption`

- top-level: introduce Gentoo-like global USE flags

  This uses the above `nixpkgs.config` infra to make `nixpkgs.config.use` option
  set that influences the default scope of `callPackage` and etc, thus
  implementing Gentoo-like use flags.

  Note that the whole point of use-flags is that they cover use cases not covered
  by overlays and overrides. For instance, it is very hard to maintain a working
  overlay of headless packages (as `minimal.nix` profile of NixOS dutifully
  demonstrates, see #29135 for more discussion), but it is almost trivial to make
  such a thing using use-flags.

  Moreover, influencing the default scope of `callPackage` and etc allows one to
  override all packages in `pkgs` all at once while keeping `pkgs` scope as-is.
  For instance, by setting `x11Support = false` in `callPackage` scope one
  will (in the ideal world, Nixpkgs' reality is much more cruel, see the actual
  patch) disable X11 support in all the packages while keeping, e.g. `xlib`
  available. The combination of these two properties
  (influencing all the packages while keeping the `pkgs` scope) is impossible to
  achieve with overlays without manually overriding almost every single package in
  scope.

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
- On x86_64-darwin:
  - New (9):
    - darkice
    - libretro.mame
    - mathematica
    - openmsx
    - pmidi
    - rtaudio
    - rtmidi
    - shairport-sync
    - traverso

# Notes

Note that the above diff shows that this _adds_ some packages on Darwin. "WTF?" you may rightfully ask after reading the changes.

What happens there is the above infra has `config.use.alsa` disabled on Darwin by default, which "overrides" all packages with corresponding scope changes on Darwin, thus removing `alsaLib` dependencies from the above packages, thus allowing above packages to be evaluated on Darwin. If stuff like this isn't cool, then I don't know what is.

I also wanted to disable PulseAudio on Darwin, because AFAIK nobody runs it on Darwin anyway, but that changes a lot of packages, so I decided against it for now.

# What's next?

- If this gets merged:

  - Most of #43672 should be ported on top of this to simplify `config` handling in the rest of nixpkgs.

  - Old `config` options, including those defined by packages, need to be added, a lot of them can then be depricated using normal NixOS module mechanisms like `mkRenamedOptionModule` and etc.

  - Ideally, package options need to be cleaned up.

- If not:

  - Unlike #56110 this is not a "demo". Clearly, this patchset can be managed outside of Nixpkgs tree without any cooperation from Nixpkgs. I.e. unless/until there's a clearly superior implementation of this I will maintain this as the first public branch of SLNOS.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56227
base-commit: 32e9296244a697d12cfd7f56bae784f0d71e3624
