From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liblapack (and other packages) fails to build with cmake 2.8.11.2
Date: Tue, 16 Jul 2013 13:29:24 +0000
Message-ID: <762.c21041652@nixpkgs.nixlore.dev>
In-Reply-To: <762@nixpkgs.nixlore.dev>
References: <762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/762#issuecomment-21041652
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's hard to judge whether that's feasible without knowing to which extend other packages are hit by that bug. Personally, I wouldn't even know how to fix this issue, so I'm probably not qualified to have an opinion on this one.

Here is a workaround made on OpenSCAD: https://github.com/openscad/openscad/pull/271, a similar thing may be done on lapack sources.

> It's a build system. We can have multiple versions of cmake. That'd allow evaluating what packages work with the most recent upstream version, while keeping broken ones still working.

It seems to be already present in nixpkgs for the 2.6.4 version of cmake. It can be the one to use only if cmake developers infirms that the problematic commit is not conform with their functional expectations.

These kind of things are generally handled directly in cmakefiles by using `CMake Policies` (http://www.cmake.org/Wiki/CMake/Policies) but such a behavior has not been implemented in this case.

> my understanding is that the latest version of cmake is broken, not the packages that fail to build with it.

As I do not have any answer from the cmake developers, it is also my current understanding of the issue.

> Personally, my preferred options are (1) patch CMake or (2) revert the CMake update.

Reverting the CMake update is not a reliable long-term solution as long as they are no resolution of this bug yet on both lapack and cmake. This would create an obsolescence on one of the most used build helper for a minor issue.
Anyway, I am currently also in favor of patching cmake.

Thanks for your participation!
