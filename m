From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable PIE hardening in more places
Date: Tue, 13 Nov 2018 18:36:49 +0000
Message-ID: <50295.c438386796@nixpkgs.nixlore.dev>
In-Reply-To: <50295@nixpkgs.nixlore.dev>
References: <50295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50295#issuecomment-438386796
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 13 Nov 2018 09:53:57 -0800, Daiderd Jordan <notifications@github.com> wrote:
> I had the same question, it's enabled for a reason so this seems kind of undesirable to me.

There appears to be confusion, perhaps I can clear it up.

We (forcably) disable PIE currently, as I understand it.
I'm not entirely sure why this is the case,
but has been the behavior for a while now and certainly before
recent changes such as those in this PR.

The explanation I'm aware of is it broke "some" things and as a result
was disabled everywhere -- I believe during last big rework in hardening
flags and quite possibly before that as well.  This PR seems to be
taking steps towards making it possible to enable PIE by default.

Recently lack of PIE was noticed to cause breakage when with musl
when **not** disabled and gold linker was used, so it was decided
to enabled PIE w/musl by default since it both seems reasonable from
a security perspective and would resolve the reported issue.

The musl-only guards for PIE were to avoid rebuilds,
but AFAIK everyone who's commented on these PR's is in agreement
that PIE seems to make sense as a general default.

This PR seems to mostly remove the misleading musl-only conditional
for disabling PIE on packages that break with it force-enabled--
I don't know but it's possible they manage PIE flags themselves.

As of last week-- I'm still catching up from travel-- it is the case
that "disabling" pie on anything other than musl has no actual effect
on the build, as only with musl (thanks to recent efforts :<3:) is the
flag even considered: with glibc we force-remove the flag regardless.

>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/50295#issuecomment-438371267Non-text part: text/html
