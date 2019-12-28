From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All options should have types
Date: Sat, 28 Dec 2019 21:26:40 +0000
Message-ID: <76184.c569452371@nixpkgs.nixlore.dev>
In-Reply-To: <76184@nixpkgs.nixlore.dev>
References: <76184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76184#issuecomment-569452371
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at some of those options to try and type them. I ran into an interesting situation with `services.tor.tsocks.config`: the implementation of the module sets this option by itself, which means that if the user uses it, NixOS does the default thing which appears to be to concatenate everything together without separators, in the style of `types.string`. (as opposed to `types.str` which cant be merged) I concluded that, if we want to put a type on such an option while preserving its behavior by oral contract, the deprecated `types.string` is what should be used. Of course every option should be looked at case-by-case. (Also I think the `tsocks` module should be nuked at some point.)

I'm working on my branch [here.](https://github.com/lourkeur/nixpkgs/tree/fix_76184) Do we want to centralize at least the trivial cases somewhere instead of opening loads of small PRs?
