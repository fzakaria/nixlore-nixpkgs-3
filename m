From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Multi-Layered Docker Images
Date: Mon, 01 Oct 2018 22:49:06 +0000
Message-ID: <47411.c426089716@nixpkgs.nixlore.dev>
In-Reply-To: <47411@nixpkgs.nixlore.dev>
References: <47411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47411#issuecomment-426089716
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@graham-at-target Cool work ! I just read your blog post on this, and I was wondering: would it be possible to merge together some of the very common layers if they are often used together ?
For example, I would guess most images will want bash, so having the first layer be bash+its deps would save a few layers compared to having bash split into glibc/ncurses/readline. This wouldn't be much worse for cache hits since most people who want glibc also want bash. In a big project, the few layers saved that way can be used to cache more dependencies, which might significantly improve build time when e.g. changing only the app code.
Finding an algorithm that computes this seems hard though, in particular since it doesn't seem to be guessable from a single project.
Does that make sense ? I'm guessing that your solution is already a significant improvement, I might be just nitpicking.
