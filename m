From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run check phase by default
Date: Wed, 25 Apr 2018 05:05:00 +0000
Message-ID: <33599.c384161645@nixpkgs.nixlore.dev>
In-Reply-To: <33599@nixpkgs.nixlore.dev>
References: <33599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33599#issuecomment-384161645
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this reasoning… I'm +1 on this…

On Wed, Apr 25, 2018, 6:47 AM Jan Malakhovski <notifications@github.com>
wrote:

> My implementation breaks nothing, it just makes broken things explicit. If
> you look at #39463 <https://github.com/NixOS/nixpkgs/pull/39463>, then,
> firstly, it's enormous, and, secondly, there are at least a couple cases
> where there's clearly a bug in nixpkgs expression that the testing found
> (but I wasn't able to fix it, things that I did fix will go into a separate
> PR).
>
> I wanted to implement this for a while, then I saw this issue and
> @edolstra <https://github.com/edolstra>'s comment several months ago and
> though to myself "well, maybe @edolstra <https://github.com/edolstra>'s
> right, but what if its not 'massive', surely, nobody actually tried" and
> decided to bite the bullet and actually run the experiment. And running the
> experiment turned out to be useful. Firstly, I fixed a bunch of bugs, and
> secondly the blowup turned out not to be really "massive", it's less that
> 2x for my system, which hurts, I agree, but not "massively" :)
>
> My implementation just adds an option config.doCheckByDefault which I
> would now keep set when I'm not doing experiments that require long
> sequences of mass rebuilds.
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/33599#issuecomment-384159541>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlsRxAdpu02YRr2jKBOMSO--QNpOoks5tr__fgaJpZM4RV8JQ>
> .
>
