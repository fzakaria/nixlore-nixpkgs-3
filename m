From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xen: modular expression
Date: Sun, 05 Mar 2017 19:43:36 +0000
Message-ID: <23441.c284256266@nixpkgs.nixlore.dev>
In-Reply-To: <23441@nixpkgs.nixlore.dev>
References: <23441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23441#issuecomment-284256266
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jan Malakhovski <notifications@github.com> writes:

> Debian, the rest of nixpkgs and I disagree. You don't compile a separate
> `ffmpeg` for every program that uses it, hence you shouldn't compile two
> (!) separate `qemu`s for `xen`.
>
> I think its wise to reuse as much nixpkgs as possible. `qemu`'s
> expression from nixpkgs has ~6 "*Support" switches that are directly
> applicable here. Should I duplicate them in `xen` expression too? That's
> nuts.

This seems like sound reasoning.

> The problem with `xen` is that its tarballs are too much
> "enterprise-level software". Fetching of sources from the net in `make`
> is nuts, building multiple internal submodules that are lager than `xen`
> itself is nuts too. Yes, its easier to distribute stuff this way in
> distribution-agnostic way, but there's no reason to comply with this
> enterprise-level craziness with nix. Nix can build stuff by itself.

This must already be handled by our current expression, since make can't
access the network anyway.

>> 4. Having three will be an _increase_ in resource utilization for
>>    Hydra, and more personally impactful, a much greater increase in
>>    time required to test when I apply patches to Xen.
>
> That's backwards logic: "now we have more test cases, so we have more
> opportunities to fail them, so lets remove the tests".

No, I disagree. This is adding many more features without test cases.
Many more ways it could build, but produce invalid results.

>> This makes me wonder why someone would want to make these changes in
>> the first place, and wonder if the additional code complexity is worth
>> the configurability.
>
> Complexity where? All options influence is this:

well, that, but I was also surprised to see the over-all nix expression
gain 200 lines of code over the old version. Not that this is
necessarily bad.

> Everything else is a refactoring to allow simpler per-version
> expressions. 90% of `4.5.nix` is references to sources, not build
> scripts. I'd say its less complex now than it was before.
>
> (Also note that OVMF was not supported before, I can't build vanilla
> Xen's OVMF. And the external one builds.)

Nice.

>> I wouldn't mind these changes so much, but current Xen maintenance
>> typically falls to me. Having additional configurability makes it
>> harder to know if my changes are breaking something, and named
>
> See "backwards logic" above.

I disagree it is backwards logic.

>> variations adds an implicit signal that this configuration is a
>> supported.
>
> That's correct. But the thing is that these configurations are actually
> more useful than the vanilla one, unless maybe if you just trying `xen`
> out for the first time or something.
>
> But, again, if you don't use it yourself then what's the difference? I
> assume you simply compiled it before. Now you can compile three
> versions, or, if you're lazy, just continue to compile the vanilla
> version, I'll take care of the rest. (Actually, the most likely case is
> that if vanilla compiles, the rest will compile too, since they compile
> _less_).

I am thrilled to have another Xen maintainer around who I can ping when
issues come up :)

> Also, if you look at my contribution history to nixpkgs, you'll notice
> that changes to `xen` were among the first things I ever contributed
> here af32fd6ce3ce2ae138c2fc2bc5c6067216f8b828

I did notice that, but chose to leave out any arguments around your
history of contributions as I took your frequency of contributions as a
negative signal on how likely it is I could ping you and get prompt
assistance.

>> Sorry, I misread the description and thought you implied you don't
>> need the light version unless you know why you need it, whereas it is
>> clear now you meant you don't need qemu-traditional unless you know
>> why you need it.
>
> Correct. Feel free to reword that to be clearer.

In this case, I would prefer _you_ make it more clear, but please see
the end of my message.

> Btw, `./nixos/modules/virtualisation/xen-dom0.nix` is fairly crazy too.
> It sets up its own bridges and firewall config, runs its own `dnsmasq`
> and stuff. I kinda planned to fix that later too (currently I just
> comment out that part in my branch and setup everything myself
> per-machine, because who needs options, right?).

Yeah... I know :/ have read it, it is definitely an interesting module.
To be clear, I'm not anti-option. I'm
anti-options-for-the-sake-of-options.

> In short, for me your comment reads like: "more (not useful for me)
> options (I don't use xen, btw) introduce new test cases, meh, don't want
> to run those, let's not".

They are not test cases, they are just packages to compile. This is an
important distinction. Compilation does not guarantee it'll work. Having
more cases may compile but be broken gives a very bad user experience
when a user hits them, and makes it much more complicated to handle when
security patches don't cleanly apply for whatever reason.

> I send the-rays-of-cosmic-love your way for the time you put into
> reviewing this PR, but I disagree.

:) That is okay, we're all pushing for a better NixOS.

> My proposal: read the old expression, read the new expression, ignore
> new configurability, feel the difference (I think the level of space
> required to correctly indent the expression usually correlates with its
> craziness, this patch considerably reduces that metric), then think
> about poor power users that want to run MirageOS on their credit-cards
> with Xen and want all those options, reconsider.

Yeah, I have read the old expression. It is crazy. I do appreciate the
clean-up you have here, it is why I've tried so hard to explain my
position. My goal with this review was:

Don't push back so hard that it is a "no", but do push back hard enough
that it requires real justification on your part.

I think you've made a good case and justification for the work you've
done. In the veign of ffmpeg, have to ask: why offer `-vanilla` and
`-slim` at all? Why not just make our default and only expression the
`-light` version?

When Xen's XSAs include patches for qemuu and qemut, how should those be
handled? Are those patches fully included in the version of qemu we
already have, and Xen is distributing them only because they have their
own (old?) copy?

Thank you for your thorough reply,
Graham
