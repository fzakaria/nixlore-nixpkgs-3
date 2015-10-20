From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Better Ruby/Bundler infrastructure
Date: Tue, 20 Oct 2015 09:57:47 +0000
Message-ID: <8612.c149501824@nixpkgs.nixlore.dev>
In-Reply-To: <8612@nixpkgs.nixlore.dev>
References: <8612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8612#issuecomment-149501824
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround you can remove therubyracer as a dependency and add nodejs
to the buildInput. Both are going to work with execjs and node is generally
more stable that having two VMs in the same executable. The dependency is
also probably only required during build to compile the assets.

On Tue, 20 Oct 2015 01:39 Charles Strahan notifications@github.com wrote:

> I've updated everyone's packages to use the new infrastructure, and
> everyone appears to be working.
> 
> I have one last thing I need to do: fix some bugs in Bundix. After that,
> this is going to staging.
> 
> I noticed that GitLab has been broken (segfault during build) for some
> time, and as much as I'd like to fix it, I'm not sure what needs to happen.
> I've opened a issue here: cowboyd/therubyracer#391
> https://github.com/cowboyd/therubyracer/issues/391
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8612#issuecomment-149386026.
