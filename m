From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liblapack (and other packages) fails to build with cmake 2.8.11.2
Date: Tue, 16 Jul 2013 12:19:34 +0000
Message-ID: <762.c21038110@nixpkgs.nixlore.dev>
In-Reply-To: <762@nixpkgs.nixlore.dev>
References: <762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/762#issuecomment-21038110
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Jul 16, 2013 at 05:14:06AM -0700, Peter Simons wrote:

> > Disable the checkPhase on liblapack and every other packages having problems because of this commit.
> 
> I don't like that idea. liblapack is a fundamental building block for many other packages. I'd rather revert the CMake update than disable its test suite.
> 
> > Make a patch on cmake to revert the changes made by the problematic commit.
> 
> Yes, that sounds feasible.
> 
> > Make patches on liblapack and every other packages having problems because of this commit.
> 
> It's hard to judge whether that's feasible without knowing to which extend other packages are hit by that bug. Personally, I wouldn't even know how to fix this issue, so I'm probably not qualified to have an opinion on this one.
> 
> Personally, my preferred options are (1) patch CMake or (2) revert the CMake update.

It's a build system. We can have multiple versions of cmake. That'd allow
evaluating what packages work with the most recent upstream version, while
keeping broken ones still working.
