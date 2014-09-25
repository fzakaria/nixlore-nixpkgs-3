From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: optimising store breaks ruby?
Date: Thu, 25 Sep 2014 14:55:22 +0000
Message-ID: <4266.c56830724@nixpkgs.nixlore.dev>
In-Reply-To: <4266@nixpkgs.nixlore.dev>
References: <4266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4266#issuecomment-56830724
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should run a

 $ nix-store --verify --check-contents --repair

Getting hard-links crossed on a read-only filesystem is quite an
achievement...

Wout.

On Thu, Sep 25, 2014 at 3:26 AM, James Cook notifications@github.com
wrote:

> Okay, I may have figured this out, and of course it has nothing to do with
> the bash update. It looks like the ruby expression gets its source from
> another directory in the nix store:
> 
> unpacking source archive /nix/store/d15d5pz55ps8mfsh0kq8avnzrwqf0677-ruby-v1_9_3_547-src
> 
> I told nix to hardlink identical files, so I guess that's how the two
> files got hardlinked.
> 
> I guess somehow my other copy of this source directory (the one depending
> on the older version of bash) somehow ended up with these files not
> hardlinked, so the build succeeds.
> 
> I will rename the issue be about hard links rather than the bash update...
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4266#issuecomment-56762600.
