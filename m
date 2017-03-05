From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xen: modular expression
Date: Sun, 05 Mar 2017 21:39:37 +0000
Message-ID: <23441.c284265036@nixpkgs.nixlore.dev>
In-Reply-To: <23441@nixpkgs.nixlore.dev>
References: <23441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23441#issuecomment-284265036
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> The problem with `xen` is that its tarballs are too much
>> "enterprise-level software". Fetching of sources from the net in `make`
>> is nuts, building multiple internal submodules that are lager than `xen`
>> itself is nuts too. Yes, its easier to distribute stuff this way in
>> distribution-agnostic way, but there's no reason to comply with this
>> enterprise-level craziness with nix. Nix can build stuff by itself.
>
> This must already be handled by our current expression, since make can't
> access the network anyway.

Yep, I'm being philosophical there.

>> That's backwards logic: "now we have more test cases, so we have more
>> opportunities to fail them, so lets remove the tests".
>
> No, I disagree. This is adding many more features without test cases.
> Many more ways it could build, but produce invalid results.

I agree that having nixos tests for booting `xen` would be nice, but I'm
not sure if this is possible, I never tried to boot `xen` on top of
`kvm`, and I don't think it will work.

>>> This makes me wonder why someone would want to make these changes in
>>> the first place, and wonder if the additional code complexity is worth
>>> the configurability.
>>
>> Complexity where? All options influence is this:
>
> well, that, but I was also surprised to see the over-all nix expression
> gain 200 lines of code over the old version. Not that this is
> necessarily bad.

Most of that is `.patch` files for things I couldn't fix with sed,
`packages.nix` and doc strings.

>> But, again, if you don't use it yourself then what's the difference? I
>> assume you simply compiled it before. Now you can compile three
>> versions, or, if you're lazy, just continue to compile the vanilla
>> version, I'll take care of the rest. (Actually, the most likely case is
>> that if vanilla compiles, the rest will compile too, since they compile
>> _less_).
>
> I am thrilled to have another Xen maintainer around who I can ping when
> issues come up :)
>
>> Also, if you look at my contribution history to nixpkgs, you'll notice
>> that changes to `xen` were among the first things I ever contributed
>> here af32fd6ce3ce2ae138c2fc2bc5c6067216f8b828
>
> I did notice that, but chose to leave out any arguments around your
> history of contributions as I took your frequency of contributions as a
> negative signal on how likely it is I could ping you and get prompt
> assistance.

Firstly, I had a fair share of rather meh experiences in pushing changes
to nixpkgs when people rejected them for years and then reimplemented
them themselves (with toposorting of `fileSystems` people picked up my
rejected branch #11484, which was nice, but most of the time things
simply get reimplemented, e.g. I'm netbooting NixOS for >3 years now,
and my original rejected proposals got reimplemented in netboot
installer ~30% ATM), most of the time reimplementations are rather 1:1
with my old changes. This is rather demotivating.

Some IMO killer features (like defaults in `nixpkgs.config` for nixos)
were rejected with such fervor that I started my own private fork with
~200 patches ATM which I rebase quite a lot. Since a lot of stuff in
those ~200 patches inter-depends it becomes less and less trivial to
separate pieces that can be merged into vanilla nixpkgs. So most of the
time I do nothing unless stuff gets really annoying to merge (this PR is
an example of that).

Also, most of the time pushing something considerable takes 1x effort in
coding and 5x effort in trying to convince people that they want it.
Which is totally fine, I'm sure I'm like that too from the outside. But
this is exhausting and I'd rather do something else.

Secondly, I hate contexts switches, prefer the "deep work" approach and
so I frequently seclude myself from everything. If you really need my
input, like something is seriously on fire - write me a couple lines
directly, not through github. Direct e-mails have their own filter rules
and I don't ignore those tags for more that a week, usually.

> They are not test cases, they are just packages to compile. This is an

In ideal world it does. 

> important distinction. Compilation does not guarantee it'll work. Having
> more cases may compile but be broken gives a very bad user experience

But there's no way to know if something doesn't work without actually
trying. I doubt more than 10 people use nixpkgs' `xen` ATM. There's no
way we can test everything with such a user base. And without those
options userbase for this expression is gonna be _less_, e.g. I'm not
using vanilla `xen`, so at least one user less.

> when a user hits them, and makes it much more complicated to handle when
> security patches don't cleanly apply for whatever reason.

Yes, but this consideration does not to apply in this case, since
options actually disable internally built stuff.

>> I send the-rays-of-cosmic-love your way for the time you put into
>> reviewing this PR, but I disagree.
>
> :) That is okay, we're all pushing for a better NixOS.

Yay!

>> My proposal: read the old expression, read the new expression, ignore
>> new configurability, feel the difference (I think the level of space
>> required to correctly indent the expression usually correlates with its
>> craziness, this patch considerably reduces that metric), then think
>> about poor power users that want to run MirageOS on their credit-cards
>> with Xen and want all those options, reconsider.
>
> Yeah, I have read the old expression. It is crazy. I do appreciate the
> clean-up you have here, it is why I've tried so hard to explain my
> position. My goal with this review was:
>
> Don't push back so hard that it is a "no", but do push back hard enough
> that it requires real justification on your part.
>
> I think you've made a good case and justification for the work you've
> done. In the veign of ffmpeg, have to ask: why offer `-vanilla` and
> `-slim` at all? Why not just make our default and only expression the 
> `-light` version?

This is the question that bugs me too, yes. As I said before, ideally
`xen` would build only `xen`'s binary and scripts, `qemu` and
`qemu-traditional` would be built with `qemu`'s overriden expression.
But

* the latter is not implemented yet, and I'm not sure `-traditional`
  part is possible,
* and I don't want to break something that seems to work.

(I'm not sure it works because I didn't test it with `xen-dom0.nix`
craziness, nor do I use `xendomains` to run VMs, but I assume it does.)

So, ideally, there would be only `-light` and two on-demand `qemu`s. But
that's not possible right now.

Less ideally, there would be `-light` and `-slim` and single external
`qemu`. That is possible already. But having those two options and
dropping `-vanilla` seems strange, and also not friendly for migrating
users.

Maybe we can switch `xen` to be `xen-light` by default after awhile, but
I'm not comfortable doing it right away. My reasoning: people other than
me will see `-light`, test it in other setups, maybe fix bugs, and then
we could switch.

In short: I'm trying not to break things by doing a minimal change to
the current top-level `xen` derivation.

> When Xen's XSAs include patches for qemuu and qemut, how should those be
> handled? Are those patches fully included in the version of qemu we
> already have, and Xen is distributing them only because they have their
> own (old?) copy?

For now we need to add them into `4.5.nix` as before. But, generally,
yes, `qemuu` is just an old version of top-level `qemu` with security
patches backported.

So, the simplest solution for getting XSAs for top-level `qemu` is to
update its `src`. Alternatively, we can patch it with the same XSA
patches since those XSAs would apply to it too (if it's old enough).

Okay. So what do you want me to do?
