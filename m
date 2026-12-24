From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: prevent VNC workers from restarting containers
Date: Thu, 24 Dec 2026 13:51:05 +0000
Message-ID: <578580.c8035070494@nixpkgs.nixlore.dev>
In-Reply-To: <578580@nixpkgs.nixlore.dev>
References: <578580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578580#issuecomment-8035070494
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224135105.kNseYgsBnGBHijSXaOjoAcD71rLTlp7pcXMAtW4A5oM@z>

> No, there are other paths to execute(), for example from wait_ready() and _stop() in nspawn_display.py.

Let me rephrase my point: we do cut the machine abstraction for nspawn only in half. We do so in a way tailored for the vnc stuff, i.e. we do not really represent an API to interact with a running process since a lot of the reamining methods in NspawnMachine still need one.

At the same time VNC startup is something that only happens together with container startup, so AFAIU we don't run into this at any random point in time. At worst, on a crash the VNC handle becomes stale, no? Though we'd either shut down properly (which cleans up VNC) or the entire nspawn client is stale too and would break already.

What I'm trying to say is, the machine interaction of VNC only happen relatively early and I think such an intrusive - and IMHO not properly cut - abstraction seems heavy-handed for this to me.

> We could probably explore careful rearrangement of stop calls such that VNC's execute() never occurs when machine.process is None, but it seems easier to take this whole capability away from the VNC worker and only let it interact with "the instance that you are married to".

Hmm, one mitigation might be indeed to do `_stop_vnc()` before `poweroff` is sent.

But let's take a step back here: to me, this "execute() starts an instance" always felt awkward. And IMHO that already shows, `shutdown()` is already having an if-guard for running poweroff and I agree, that's racy already.

@tfc do you happen to know if the "execute() starts instance" thing was something you just took over from the old Perl codebase or if there was a reason for introducing it in the past few years? I'm wondering if we should just throw and for foundational code like the VNC client we catch and shut the vnc client down too.

And a final note: am I missing something or is your current patch also not a 100% protection against races as it doesn't involve locking on its own and the datastructures aren't thread-safe? Like, as soon as you'd have some threading in your test-script you could have a shutdown racing with an execute again. Or to put it in a different way: I'm not sure how you'd run into _controlled_ premature `shutdown()` racing with something else without any parallelism?

I hope it's kinda understandable what I'm trying to say, it took me several iterations now to write this comment.
