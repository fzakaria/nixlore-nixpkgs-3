From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mostly blank screen after x-updates merge.
Date: Tue, 23 Oct 2012 18:54:09 +0000
Message-ID: <163.c9713523@nixpkgs.nixlore.dev>
In-Reply-To: <163@nixpkgs.nixlore.dev>
References: <163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163#issuecomment-9713523
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Oct 23, 2012 at 11:50:14AM -0700, Vladimír Čunát wrote:

> I can't see anything wrong in dmesg, the only suspicious line is
> [   13.464859] mtrr: no more MTRRs available
> but I don't understand whether it could be connected to the problems or not.
> 
> The fglrx error really does seem like it's a wrong version for your kernel, but I don't have a clue why you're linking to _nvidia_ issue...

I think that MTRR is outdated in recent computers, and PAT is the more flexible
way to tell the kind of caching for memory regions. But these computers can use both
I think.

Some X drivers may still use MTRR rules update. There are kernel commandline
parameters for simplifying the MTRR table, to try to use less entries.

I don't know how much this helps. :)

Regards,
Lluís.
