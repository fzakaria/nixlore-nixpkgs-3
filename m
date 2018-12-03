From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: make time-sync.target block until initial adjustment with all NTP daemons
Date: Mon, 03 Dec 2018 23:00:07 +0000
Message-ID: <51338.c443903437@nixpkgs.nixlore.dev>
In-Reply-To: <51338@nixpkgs.nixlore.dev>
References: <51338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51338#issuecomment-443903437
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer if this would not delay my laptop/desktop bootup time, where I don't care about clock skew at all similar to: #44524 (comment)

`time-sync.target` is only depended upon by few critical services (Ceph and Cockroach as of this writing) and `multi-user.target` isn't one of them -- though bringing *in* Ceph on your desktop or Laptop will transitively do so. If your system requires software that must have accurate time-synchronization, then it's unavoidable: it's a correctness concern.

(In this case, `multi-user.target` maybe isn't the right dependency -- you don't necessarily want to block `login` on waiting a long time for Cockroach/NTP, even on a database server, but I'm unsure of what else to target for services that must be started on all boots?)

But realistically most desktop software will be fine for the first synchronization, and this won't get pulled into `multi-user.target`. It could still happen somehow, though-- for example, a [Roughtime](https://blog.cloudflare.com/roughtime) service could be used in conjunction with NTP on a piece of desktop software, but you probably aren't going to see this today or anytime soon. (Just making the possibility clear.)

Also, realistically speaking, NTP is *extremely important* as an undocumented dependency for a substantial amount of software, clustering databases aside -- an extreme amount of network-oriented software (even very simple stuff) often implicitly relies on clock synchronization. But adding `time-wait.sync` to everything isn't practical, either, and I have no intentions of changing this.

> But I guess your plan was to make this some kind of optional target clustered software can depend on.

I would argue it should be non-optional in the cases of CockroachDB or Ceph, i.e. they should be `Requires=/Before=` -- because proper synchronization is critical to prevent node failure or catastrophic error. In these cases the daemon either will fail (for some reason) or the waiting process will timeout (to be done, this patch doesn't just yet) resulting in the service failing too, which is the appropriate course of action, I would argue.

Other software, if appropriate, can relax the constraint by moving to `Wants=/Before=` and even dropping `Before=` (to allow concurrent execution) if time is less important but still necessary.
