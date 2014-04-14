From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Mon, 14 Apr 2014 14:42:11 +0000
Message-ID: <445.c40373241@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-40373241
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Apr 14, 2014 at 4:15 PM, Vladimír Čunát notifications@github.comwrote:

> Hmm, I thought that generation of profile information was deterministic
> (assuming that we run a deterministic program). In docs I see nothing that
> would confirm either of the options.
> http://gcc.gnu.org/onlinedocs/gcc-4.8.2/gcc/Optimize-Options.html#Optimize-Options
> 
> I found some data that confirm the speedup is likely singificant.
> http://gcc.gnu.org/ml/gcc/2013-03/msg00210.html
> Just imagine what difference this makes to Hydra.
> 
> Note: while the gcc instances might differ, the results produced by each
> should certainly be binary equal, so the situation doesn't seem too bad to
> me.

I don't think it is worth sweating over a 10% performance issue.
Deterministic builds have architectual advantages that can give _several
orders of magnitude_ faster builds both by using ccache and
untrusted/semi-trusted machines.

ccache itself can give an order of magnitude faster builds. Already, with
the gcc-wrapper changes to fix **DATE** and **TIME**, hydra can use ccache
extensively together with affinity scheduling of tasks (no nfs).

For deterministic builds, semi-trusted machines can also be added to
Hydra.  These machines can build the leaves of the dependency DAG, and
hydra can randomly check that the results are deterministic.

These two changes could in theory boost hydra performance by an order of
magnitude, not just 10%.

Now that does not preclude having PGO in gcc, but in light of those
possibilities, I think it is better to take the security win of having a
deterministic gcc and only get a 90x instead of a 100x build speedup.

The security win is that when gcc is deterministic, no backdoor can be
introduced into gcc unless it is already there.  A backdoor in gcc can
compromise everything in the system by compromising key components such as
the sha256sum calculation and putting various backdoors into the system.

Without a deterministic gcc, no security advantage is gained from
deterministic builds, because the determinism is only calculated by tools
that can be compromised.  Thus with a non-deterministic gcc, there is no
guarantee that you and I have the same binary even though sha256 says so.
Basically there are no guarantees at all, which means that hydra must be
100% trusted.
