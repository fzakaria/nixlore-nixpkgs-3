From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Tue, 23 Jun 2020 22:25:42 +0000
Message-ID: <73795.c648460377@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-648460377
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replying to https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-555810414

> Does `configVersion` need to be changed,

Yes, config for 2.13 ([change introduced in 2.12.91](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/9a0fcb948fe7346f6c68028b2e54ab600a2a2a6f)) is not backwards compatible with 2.12. It is already bumped in the current revision.

> and what does this mean for `fontconfig_210`?

It will continue to use unprefixed config, though we might eventually want to remove that.

> Do we need three nested sets of conf directories now, or only the two as we have presently?

Only if we care for people using apps build against Nixpkgs’s fontconfig 2.12 on NixOS system with fontconfig 2.14.

We might not even need that if we backport https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/528b17b2837c3b102acd90cc7548d07bacaccb1f, assuming that the [warning](https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-634952697) from unknown `description` does not cause the breakage. We could then even keep the old `configVersion`.

> (and how do we know/determine the answers to these questions?)

Need to run Arch/Manjaro VM, apply the [patch](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/528b17b2837c3b102acd90cc7548d07bacaccb1f) to `/etc` and then run an app from current nixpkgs-unstable (fontconfig 2.12.6).

**Edit:** confirmed on Ubuntu 20.04 (with fontconfig 2.13.1), gedit now only compains:

```
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "description"
```

so it should be safe to apply the patch and keep the same `configVersion`.

**Edit 2:** Actually, Ubuntu uses 2.13 so I had to also verify that the changes between 2.13 and 2.14 RCs (2.13.9x) are not backwards incompatible:

https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commits/def1d00036a4e828382027292a167203c6c7a0b4/fonts.dtd
* unknown values for `prefix` attribute appear to be ignored https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/1aa8b700c3f09a31c78e7834e0db373f80b5e226
* `description` element only seems to cause warning as mentioned
* https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/c4324f54ee16e648ba91f3e9c66af13ab3b1754c adds a new `map` attribute to `dir` element. This is potentially breaking but does not appear to be used in the config files.
* fortunately, it was changed [subsequently](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/a563a1802ef930374f88e6c7198e1b5ffe7582dd) replaced by a `remap-dir` top-level element, which should just cause a warning, though it has some attributes which might caused errors. But it is not used in any shippped configs.
* new `reset-dirs` top level element :nauseated_face:, should only cause warning https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/def1d00036a4e828382027292a167203c6c7a0b4
