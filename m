From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Get rid of go 1.13
Date: Tue, 05 May 2020 20:27:50 +0000
Message-ID: <86036.c624288219@nixpkgs.nixlore.dev>
In-Reply-To: <86036@nixpkgs.nixlore.dev>
References: <86036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86036#issuecomment-624288219
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take a look at that pr tonight - if something doesn't work on go 1.14
we should ensure that we have an updated bug report to go :). Do you happen
to know how to repro the failure? Just run it?

Historically, we haven't done a good job of keeping up to date on go (we
migrated off 1.12 last week, 3 months after it was deprecated), so I'm
trying to move everything forward onto the latest release as much as
possible.

If we need to add go 1.13 back it's a pretty simple diff, but we should
only do it if it's actually an upstream bug :).

On Tue, May 5, 2020, 15:51 1000101 <notifications@github.com> wrote:

> There are packages, like #86957
> <https://github.com/NixOS/nixpkgs/pull/86957>, which, although they
> build, won't work on 1.14 (just yet). We should give the developers time to
> adapt to these changes as long as 1.13 is supported. There's no point in
> having broken packages in nixpkgs.
>
> From https://golang.org/doc/devel/release.html:
> Each major Go release is supported until there are two newer major
> releases.
>
> From https://golang.org/project/:
> Go 1.14 (February 2020)
> Go 1.13 (September 2019)
>
> Go release cycle is 6 months so that gives us plenty of time for dropping
> the support sometime before 20.09, but it was rather hasty to remove it so
> early before EOS.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/86036#issuecomment-624270993>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADWWN3WO2AQBINX4REJNZTRQBU4RANCNFSM4MRCCPTA>
> .
>
