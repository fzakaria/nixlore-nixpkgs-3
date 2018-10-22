From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.2 -> 18.2.3
Date: Mon, 22 Oct 2018 17:58:27 +0000
Message-ID: <48733.c431916086@nixpkgs.nixlore.dev>
In-Reply-To: <48733@nixpkgs.nixlore.dev>
References: <48733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48733#issuecomment-431916086
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 22 Oct 2018 08:05:08 -0700, David McFarland <notifications@github.com> wrote:
> https://gitlab.freedesktop.org/mesa/mesa/commit/83ea8dd99bb16e5d9bb880e64cd2047abc536b70#6ab322842dcea8eb54ec156adebb56a70bf10ace_115_125
>
> Am I crazy, or will this just take the first byte of the sha1?  That seems like a terrible idea.  I don't even really like the idea of taking the first uint32_t, but it seems like that was the intention.
>

Wow, good catch!

Looks like that was unintentional, agreed.

Even so, as you point out uint32_t is still worrisome...

This seems to be a pattern, I wonder what the explanation is?
The pattern I'm referring to is one I've seen elsewhere
(such as in some places of LLVM, although it's since been
changed although IIRC it was for some other reasons)
where a cache key is derived from a (to me, shockingly) small
portion of a much larger hash that's careful to be derived
from all the relevant input parameters.

It's like if we decided to delete all but the first 2 characters
of store paths and deduplicate according to what matched :(.

But honestly I've seen this in code from folks who I respect quite a bit
so I'm rather curious what the reasoning might be.

Anyone know? :)

For fun, some brainstorming guesses:

* "If correct behavior depended on lack of collisions, using more bits
from the hash will only serve to avoid the bug in testing but
your customers will find it eventually-- so might as well 'force the
issue' by using a small prefix so testing encounters this if it matters"
* concerns about performance of copying larger key around ?
  * Not sure this makes sense considering you're still computing the
    full width hash anyway... but maybe there's situations this makes
    sense.
* Similarly: challenges abstracting over hash technique used
  or length of hash, use size known to surely be smaller than
  anything used on all archs now or in the future (32bits for example).
* "32bits is good enough for everyone"
* Maybe it's the default approach in domains they work in,
so it was what they reached for when implementing this.

Regardless glad I made sure to get some review attention on this before
proceeding!

--------

Unrelated to the hashing issue, but just wanted to report that as my
"daily driver" this version works great (xps 9560)-- which says nothing
about validity of hash concerns but at least confirms otherwise it's
functional in at least one deployment :).

>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/48733#issuecomment-431862089Non-text part: text/html
