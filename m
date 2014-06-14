From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Sat, 14 Jun 2014 06:15:20 +0000
Message-ID: <2821.c46079766@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-46079766
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Jun 14, 2014 at 12:05 AM, wmertens notifications@github.com wrote:

> You know, having a uid registry for daemon users is totally doable, we
> don't have millions of daemons in nixpkgs.
> 
> No, we have something even worse - concurrent development. Say person A
> assigns uid 123 to his daemon, and person B assigns the same uid to some
> other daemon. Now they can't merge their development without (a) choosing
> an ordering and (b) changing the uid's to match. The uid registry is
> non-modular and hinders doing anything interesting with daemons.
