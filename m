From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xen: modular expression
Date: Sun, 05 Mar 2017 18:42:41 +0000
Message-ID: <23441.c284250408@nixpkgs.nixlore.dev>
In-Reply-To: <23441@nixpkgs.nixlore.dev>
References: <23441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23441#issuecomment-284250408
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall, as the defacto maintainer of Xen (despite not being a user)
> I'm not really excited about having 3 variations of Xen packaged.
> Remaining as close as possible to upstream makes my life easier.

Debian, the rest of nixpkgs and I disagree. You don't compile a separate
`ffmpeg` for every program that uses it, hence you shouldn't compile two
(!) separate `qemu`s for `xen`.

I think its wise to reuse as much nixpkgs as possible. `qemu`'s
expression from nixpkgs has ~6 "*Support" switches that are directly
applicable here. Should I duplicate them in `xen` expression too? That's
nuts.

The problem with `xen` is that its tarballs are too much
"enterprise-level software". Fetching of sources from the net in `make`
is nuts, building multiple internal submodules that are lager than `xen`
itself is nuts too. Yes, its easier to distribute stuff this way in
distribution-agnostic way, but there's no reason to comply with this
enterprise-level craziness with nix. Nix can build stuff by itself.

Ideally, we want to drop `qemu` building from `xen` expression
altogether, override `qemu`'s `src` with corresponding revision from
`xen`'s fork and provide that with vanilla xen. Not sure how this is
gonna work with `qemu-traditional`, probably needs some code stealing
from Debian and/or more options to `qemu` expression. This patch set
moves `xen` in that direction without, AFAICS, loosing anything.

> 1. Typical VM usage involves lots of wasted space as each VM has
>    plenty of its own overhead.

Typical - maybe. But you can use `xen` as a kind of micro-kernel to run
bare-metal programs in OCaml and Haskell, and those don't waste anything
and run on credit-card-sized computers.

> 2. Typical users will be receiving a packaged Xen from the upstream
>    cache, eliminating build time.
> 3. Users that don't use the upstream cache are going to be spending
>    plenty of time compiling, that a reduction in Xen isn't going to be
>    a sizable improvement.

`qemu` built with all the "*Support" options set is 271M. I think that
is considerable. Arguably, you don't need that for typical `xen` usage.
Typical x86-only `qemu` is 26M. Multiply that by two. You can get very
usable suckless.org Linux systems fit in 50M.

> 4. Having three will be an _increase_ in resource utilization for
>    Hydra, and more personally impactful, a much greater increase in
>    time required to test when I apply patches to Xen.

That's backwards logic: "now we have more test cases, so we have more
opportunities to fail them, so lets remove the tests".

> Indeed, the `-slim` variation even calls out that its parts may get
> out of sync. I don't know what that means or how to fix it, but it
> doesn't seem like a good scenario.

`ffmpeg` gets out of sync with its referers too. What do we do in that
case? We make another expression and hold it till its needed or update
outdated packages. I see no problem here.

> This makes me wonder why someone would want to make these changes in
> the first place, and wonder if the additional code complexity is worth
> the configurability.

Complexity where? All options influence is this:

  configureFlags = []
    ++ optional (!withInternalQemu) "--with-system-qemu" # use qemu from PATH
    ++ optional (withInternalTraditionalQemu) "--enable-qemu-traditional"
    ++ optional (!withInternalTraditionalQemu) "--disable-qemu-traditional"

    ++ optional (withSeabios) "--with-system-seabios=${seabios}"
    ++ optional (!withInternalSeabios && !withSeabios) "--disable-seabios"

    ++ optional (withOVMF) "--with-system-ovmf=${OVMF}"
    ++ optional (withInternalOVMF) "--enable-ovmf";

and xenfiles.

Everything else is a refactoring to allow simpler per-version
expressions. 90% of `4.5.nix` is references to sources, not build
scripts. I'd say its less complex now than it was before.

(Also note that OVMF was not supported before, I can't build vanilla
Xen's OVMF. And the external one builds.)

> If there are more compelling and specific reasons to have the
> configurability, I could be convinced that it is worth it.

See above.

> If there are more compelling and specific reasons to have variations
> provided by Nixpkgs, I could be convinced it is worth that, too.

See above.

> I wouldn't mind these changes so much, but current Xen maintenance
> typically falls to me. Having additional configurability makes it
> harder to know if my changes are breaking something, and named

See "backwards logic" above.

> variations adds an implicit signal that this configuration is a
> supported.

That's correct. But the thing is that these configurations are actually
more useful than the vanilla one, unless maybe if you just trying `xen`
out for the first time or something.

But, again, if you don't use it yourself then what's the difference? I
assume you simply compiled it before. Now you can compile three
versions, or, if you're lazy, just continue to compile the vanilla
version, I'll take care of the rest. (Actually, the most likely case is
that if vanilla compiles, the rest will compile too, since they compile
_less_).

Also, if you look at my contribution history to nixpkgs, you'll notice
that changes to `xen` were among the first things I ever contributed
here af32fd6ce3ce2ae138c2fc2bc5c6067216f8b828

I'd say I have enough history with `xen` expression to know what power
users need.

> Sorry, I misread the description and thought you implied you don't need the light version unless you know why you need it, whereas it is clear now you meant you don't need qemu-traditional unless you know why you need it.

Correct. Feel free to reword that to be clearer.

Btw, `./nixos/modules/virtualisation/xen-dom0.nix` is fairly crazy too.
It sets up its own bridges and firewall config, runs its own `dnsmasq`
and stuff. I kinda planned to fix that later too (currently I just
comment out that part in my branch and setup everything myself
per-machine, because who needs options, right?).

In short, for me your comment reads like: "more (not useful for me)
options (I don't use xen, btw) introduce new test cases, meh, don't want
to run those, let's not".

I send the-rays-of-cosmic-love your way for the time you put into
reviewing this PR, but I disagree.

My proposal: read the old expression, read the new expression, ignore
new configurability, feel the difference (I think the level of space
required to correctly indent the expression usually correlates with its
craziness, this patch considerably reduces that metric), then think
about poor power users that want to run MirageOS on their credit-cards
with Xen and want all those options, reconsider.
