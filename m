From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Sat, 14 Jun 2014 06:39:22 +0000
Message-ID: <2821.c46080102@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-46080102
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But if the daemon modules are abstracted over the uids they need, the user that imports the modules is responsible for assigning non-conflicting uids. I don't see why the uids must be hard-coded in the modules? I mean, if the daemons stores data at some path, this could possibly also conflict, but it is quite natural to have a datadir option and let the user handle conflicts.

I think it makes perfect sense to let the user manage the uid registry, since it ultimately depends on how the surrounding environment looks like (filesystem contents, fileservers, other daemons etc).

On June 14, 2014 8:15:17 AM CEST, Mathnerd314 notifications@github.com wrote:

> On Sat, Jun 14, 2014 at 12:05 AM, wmertens notifications@github.com
> wrote:
> 
> > You know, having a uid registry for daemon users is totally doable,
> > we
> > don't have millions of daemons in nixpkgs.
> > 
> > No, we have something even worse - concurrent development. Say person A
> > assigns uid 123 to his daemon, and person B assigns the same uid to
> > some
> > other daemon. Now they can't merge their development without (a)
> > choosing
> > an ordering and (b) changing the uid's to match. The uid registry is
> > non-modular and hinders doing anything interesting with daemons.
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-46079766
