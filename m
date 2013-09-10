From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dwarf-fortress does not run
Date: Tue, 10 Sep 2013 12:52:57 +0000
Message-ID: <710.c24156938@nixpkgs.nixlore.dev>
In-Reply-To: <710@nixpkgs.nixlore.dev>
References: <710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/710#issuecomment-24156938
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's it! I think I've got it working now.

I haven't thought about building a new SDL_image with a 'correct' libpng
(12). 3874a86 hopefully fixes it :)

(When you try, backup and delete your df_linux directory BEFORE running the
new build)

On Tue, Sep 10, 2013 at 1:48 PM, Vladimír Čunát notifications@github.comwrote:

> My tip is that there's some ABI incompatibility. We usually don't much
> care due to our pure setup of mostly source-built packages. For example,
> are you sure it's compatible with libpng-1.6.*? (That's the current default
> on all major branches.)
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/710#issuecomment-24153597
> .
