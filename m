From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 18:29:08 +0000
Message-ID: <36881.c372771005@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372771005
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Please read the very last sentence of this post first. Because I feel like you never read all of anything I write. Sorry, if I misunderstood.

> @oxij Please cut it out with the constant attacks on and belittling of other contributors. (E.g. asking them if they're Stasi. We're talking about a sound system here, FFS.)

That was exactly my intention as specified in

>> I specifically tried not to mention all of this in this PR because this has purely technical merits.

> The tone of smug superiority is also getting a bit tiresome.

Well, my writing is fairly representative of the way I normally talk (a lot and passionately about the topics I care about), so I guess I'm such a [censored for smug superiority reasons] jerk then. Okay.

Please note, however, that I'm much less smug and/or overly-passionate when people actually address my technical arguments. The main source of my tone of smug superiority comes from the fact that when I f*ck up, I acknowledge it, fix it, and move on (which is easy to confirm by reading my messages to this issue tracker), while most of what I consider technical f*ckups in Nixpkgs persist even when you're just one revert (or one merge) away from fixing it. Which I do constantly point out, yes.

If you would just address the technical arguments and clearly document all trade-offs Nixpkgs is supposed to make, I would shut up.

For instance, this whole PA thing looks like "we want the most vanilla firefox to run on Nixpkgs, even if it produces some security issues" trade-off to me. It is a valid convenience-to-security trade-off (I don't like it, but it is valid). Is it documented anywhere? I don't think so.

> impression is that PA is currently the most widely supported by applications

To recap #29250

>>     $ cd nixpkgs/pkgs
>>     $ ag alsaLib | cut -d ':' -f1 | sort | uniq > alsa
>>     $ ag libpulse | cut -d ':' -f1 | sort | uniq > pulse
>>     $ cat alsa pulse | sort | uniq -d > both
>>     $ wc -l alsa pulse both
>>       272 alsa
>>       139 pulse
>>        87 both
>>
>> So, ~185 expressions mentioning ALSA without libpulse, ~52 expressions
>> mentioning libpulse without ALSA. I think we have a clear winner in
>> "better supported by applications" category.

I don't care which one is the default if one can use Nixpkgs without having a single bit of PA on the system. Before `libcardiacarrest` that was hard, now it's easy.

If most NixOS users want to make PA the only supported sound system on NixOS, then, please, go ahead. Same with "NixOS is systemd-only distro" and other such issues where NixOS disagrees with SLNOS some of which you mention.

All I really want from you (@edolstra and the rest of the core team) is an official document that outlines those decisions, trade-offs and arguments for them so that people could argue by using counterarguments and not by making smug comments about the current state of `master` you unilaterally bestow upon us.
