From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuplot on MacOS X (2nd attempt at #1166)
Date: Sat, 09 Nov 2013 13:32:03 +0000
Message-ID: <1190.c28127019@nixpkgs.nixlore.dev>
In-Reply-To: <1190@nixpkgs.nixlore.dev>
References: <1190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1190#issuecomment-28127019
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some doubts about the change from `emacs` to `emacs-nox`. Wouldn't it be much better to customize the default `emacs` attribute so that it doesn't pull in gtk when building on Darwin?

What bothers me about `emacs-nox` is that this attribute is used nowhere else, really, and I ended up building another copy of Emacs just to build gnuplot despite the fact that I have a full-blown Emacs in my store already. I realize it's a build-time only dependency and it's going to be gargabe-collected and all, but it still feels a little awkward.

Anyway ... I don't feel strongly about this. Just my 2 cents.
