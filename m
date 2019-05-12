From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Sun, 12 May 2019 18:21:04 +0000
Message-ID: <24844.c491617547@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-491617547
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>we will keep having problems, because software just doesn't expect this

We already have this problem all the time because we don't put everything in `/usr` :)

>Note that these solutions also prevent overriding libraries

Only with `LD_LIBRARY_PATH`. `LD_PRELOAD` should still work, I think.

As for patching glibc, I think that's even further in the domain of "virtually nobody does it that way". Not to say that I'm opposed to it :grin:

One other option that might be worth considering is using the existing `ld.so.cache` mechanism, but generating per-package caches instead of a global shared cache.
