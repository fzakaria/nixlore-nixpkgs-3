From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Rework grsecurity support
Date: Fri, 10 Jun 2016 20:34:01 +0000
Message-ID: <16107.c225288514@nixpkgs.nixlore.dev>
In-Reply-To: <16107@nixpkgs.nixlore.dev>
References: <16107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16107#issuecomment-225288514
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fine in principle, looking over the changes. Also, I agree that the proliferation of kernels really gives an illusion of choice, so minimizing the common cases is fine - the secure desktop variant is perfectly OK for 'normal' or 'production' usage. Personally I still think this needs more work[1] to make it more usable but this is all a step in the right direction, vs my shitty old version.

Making sure we can handle Xen, etc is all a separate task IMO, so I'd suggest just moving forward with this and discuss what we need as the next step.

As for server kernels, I'd suggest punting on them for now, but include them if you want. Server mode does enable some more important features but some of them really don't work for us yet (such as TPE, but things like the IO protections for `hwclock` etc are nice). So I wouldn't worry about that either, just yet.

However, the real benefit of a server kernel is that you build it yourself in a restricted environment, so you can enable features like RANDSTRUCT and HIDESYM to offer enhanced protections (self-built kernels are also important as you get features like Intel memory protection keys, because execute-only pages are worthless against code-reuse attacks if you can just download a copy of the kernel from your distribution and look at it. Luckily grsecurity already has RAP to mitigate code reuse ;)

Basically: go for it.

[1] Obviously, my NixOS-related time these days is minimal since I have a million other open source commitments, but I'd be willing to find my notes on this and write them down somewhere fully, sometime.
