From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Provide GIT_SSL_CAINFO if missing
Date: Fri, 10 Oct 2014 18:06:09 +0000
Message-ID: <4440.c58694007@nixpkgs.nixlore.dev>
In-Reply-To: <4440@nixpkgs.nixlore.dev>
References: <4440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4440#issuecomment-58694007
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So in general we're trying to avoid having global state, which other
distributions are happy to do.

So where other distributions have certs under /etc/, we have an environment
variable. Where they hardcode paths, we could hardcode the single
environment variable that stores that path?

Wout.
(on phone, sorry for brevity)
On Oct 10, 2014 7:06 PM, "Peter Simons" notifications@github.com wrote:

> Didn't we have this kind of patch for git but ended up reverting it a few
> months ago?
> 
> Personally, I'd much rather ship an $out/etc/profile.d/git.sh script that
> sets up the environment properly than adding a wrapper around git.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4440#issuecomment-58685025.
