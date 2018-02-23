From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: disable sound by default, if stateVersion >= 18.03
Date: Fri, 23 Feb 2018 00:01:40 +0000
Message-ID: <35355.c367864633@nixpkgs.nixlore.dev>
In-Reply-To: <35355@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-367864633
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

=/ Well.

> Let me start with recognizing that you don't care for PulseAudio and possibly the entire FreeDesktop software universe.
> ...

I do care about PulseAudio, I care about it so much that I read its source and, as you see, now put a lot of effort into trying to prevent it ever running on as many machines as possible.

Anyway.

I apologize if I offended anyone, as that was not my intention (never ever felt such an intention in my life). But, please try to look at what happens to NixOS from my point of view. Lets forget about issues with systemd, use-flags and SLNOS even.

So, I follow GitHub issues and look into `git log -p --grep pulseaudio` (seriously, just look at the log) and see this constant push for PulseAudio by default. I ask myself "Why is that?" I see three possibilities: I simply don't understand something, incompetence, malice. So I ask technical questions like "why do you even need it? and why do you need to link against libpulseaudio in apps that support ALSA when they would work via ALSA->PA adapter anyway?`. And get no answers. Instead I get ignored and PRs get merged. So I make a PR that goes the other direction (#35041), and get :-1:s that cite same factually incorrect technical arguments.

Note that in the recently merged #35005 and ignored #35041 I'm exactly concerned that people will use arguments of #35292 for PulseAudio by default.

Then, just as #35005 gets merged, I see #35292 pop up after the long discussion of #29250 (and by the same author as #29250!) using exactly the arguments I was concerned about. I thought I were dreaming, but I were not.

Then this PR gets split off out of #35292, and instead of doing what it states, it also sneaks in a change that suggests you need to run PulseAudio by default to get sound.

Yes, I got triggered by this. Would you not be?

> upstream software

Right. Do you remember #29250 where I said

>     $ cd nixpkgs/pkgs
>     $ ag alsaLib | cut -d ':' -f1 | sort | uniq > alsa
>     $ ag libpulse | cut -d ':' -f1 | sort | uniq > pulse
>     $ cat alsa pulse | sort | uniq -d > both
>     $ wc -l alsa pulse both
>       272 alsa
>       139 pulse
>        87 both
>
> So, ~185 expressions mentioning ALSA without libpulse, ~52 expressions
> mentioning libpulse without ALSA. I think we have a clear winner in
> "better supported by applications" category.

What are your counterarguments? Sure, there is n=1 of firefox, but after what they did with their 'Mr. Robot "study"' and having read PA code myself I now can't interpret their

> nobody wants to support it [PulseAudio] and we don't have time to do it

as anything but malice (sorry to all the honest firefox devs, but what else do you expect me to do here?).

> a very common option to enable, so lets do it by default

I agree that it is a common option, but

- it is much more common to leave everything to the defaults,
- most people that do enable PA simply don't know better, it's highly improbable that they actually need any of its features ALSA doesn't provide already, but they expose themselves to a huge security liability.

Just as an experiment, run

```
$ grep 'gstreamer.*bad' pkgs
```

Every app that has `gstreamer-plugins-bad` and feeds them from the network (e.g. `liferea`) is a security liability (I planned to PR SLNOS fix for this eventually, but now I wonder if I should even try). They are called "-bad" for a reason, look it up if you don't believe me. If you look at PA's internals, you'll understand my concern with this whole thing. _It's exactly the same problem._

Personally, I think that making or even suggesting to users to run PA by default and especially to connect it to networking software like `firefox` is simply ethically unacceptable.

Should I've said "NSA", "KGB", "an advanced persistent threat" instead of "Stasi"? I don't care about the pleasantries. I care about technical details. Connecting PA to untrusted data sources is madness and anyone willingly pushing it is either underinformed, crazy or malicious. No offense intended.

> Your behavior on these recent pull requests have distressed, upset, and frustrated fellow members of the community.

Again, I apologize. Mental institutions part, indeed, was a bit too much. But the sequence of "let's enable pulseaudio by default" and "let's disable sound by default unless pulseaudio is enabled" got me flipping my tea table here, so, I think, you have to understand and pardon that paragraph.

> Firstly: it is not appropriate to compare a configuration setting about sound to the Stasi, or a re-framing of a poem about the systematic extermination of people.

I disagree. I think it was appropriate. That poem is about social responsibility. Not connecting PA to the net in a social responsibility to our users.

> Secondly: ...

Addressed above.

> When people do things you disagree with, it is not stupid. ...

Addressed above.

> Franz is not lying when he interprets his experience and observations and concludes that most NixOS users are using PulseAudio. It is not appropriate to accuse well-meaning core contributors of lying.

Franz, I apologize, I did not mean that you were lying.

I was writing that part just after I flipped the tea table, and, indeed, it turned out to be ambiguous.

I purely meant that I think that Mozilla are deliberately (again, sorry to all the honest mozilla devs) misleading with their interpretation of the usage stats they collect, nothing else.

Note, that my general statistical observations from that part still are not addressed. Thus, I think, that even if we ignore all of the above, the argument "normal users want this by default" is not as clear as you present it to be. Just sayin'.

> SLNOS

Unrelated. This is a purely technical discussion.

> Otherwise, please tone down your rhetoric and cease with the personal attacks. 

I did not personally attack anyone, I never personally attack anyone, I attacked their patches that I find malicious. Surely, most of the "advanced persistent threats" and nixpkgs contributors are good people that pursue noble goals (state security and convenience for users respectively). But I don't care if they are good people or if their goals are noble when by following their goals they expose normal people to security and privacy threats.

I think this is simply ethically unacceptable.
