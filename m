From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 16:54:53 +0000
Message-ID: <36881.c372738152@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372738152
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc

> To be clear, I'm a strong -1 on this change and similar attempts to _**change our currently PulseAudio-supportive policy**_ without an explicit move by the
> community to accept this as a goal.

You see, my whole problem with this is I don't see a place where this "PulseAudio-supportive policy" was enacted. As I said in https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-367864633 all I see is a stream of changes to `master` that make it harder and harder to decide on any other policy. If you point me to the discussion/vote that enacted this policy I'll back off from this issue and will stop poking all PRs that mention PulseAudio.

@fpletz

> Have you explored a solution like mesa-drivers in `/run/opengl-drivers`? The problem with that approach is that NixOS will be needed for PA-based applications. Maybe the RUNPATH can be patched so they will fall back to `libcardiacarrest`?

Please, elaborate. I'm unsure how `/run/opengl-drivers` is supposed to work on non-NixOS systems. AFAIK, we just shove those paths everywhere we can.

@abbradar

> Does it try to start it by itself if not started when using `libpulseaudio`?

Oops, sorry, I misread that part as being a question about `libpulseaudio`, not about the application. But the rest is still valid.

> libglvnd

As I noted in #35374, in my opinion, `libglvnd` was made for completely different reason: to support different `libGL`s for different screens. It's good that Nixpkgs has it now, but it doesn't solve `LD_LIBRARY_PATH`/FHS problem. I can make "`libpulsevnd`" with just `sed`, as it's is purely mechanical since there's no state except "PA lib loaded or not", but, in my opinion, it makes no sense, because it doesn't solve the underlying problem.

I'm ok if we solve that problem first (or make `libpulsevnd`) before merging this. I don't want to inconvenience anyone (unlike #35355 did, just sayin'), if you think FHS problem is too much of inconvenience, ok, I see your point.

My intention with `libcardiacarrest` was to make other policies other than "PulseAudio by default" possible, easy and convenient. If Nixpkgs needs some more changes to make it even smoother, ideally, so smooth that it would stop being a political decision altogether (because either choice would be equally convenient), ok, I'm all ears.

So, in short, I see I'm lacking `support32Bit` in this PR (will do) and Nixpkgs lacks some sane solution to `LD_LIBRARY_PATH` problem (I made several proposals in #31263, I will experiment with those). Anything else?
