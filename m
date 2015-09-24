From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: Add prefetcher for github
Date: Thu, 24 Sep 2015 12:55:40 +0000
Message-ID: <9978.c142919225@nixpkgs.nixlore.dev>
In-Reply-To: <9978@nixpkgs.nixlore.dev>
References: <9978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9978#issuecomment-142919225
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Sep 23, 2015 at 09:31:59AM -0700, Tristan Hume wrote:

> @avnik I think what @jagajaga seems to be getting at is that 
> instead of wrapping the interface to fix the issue maybe you
> should just add the handling code  (maybe as an option) 
> to either `nix-prefetch-zip` or `nix-prefetch-git` where you
> give it a URL like `nix-prefetch-zip 
> https://github.com/jagajaga/myPackage/archive/v0.1.tar.gz`

Well, we have a lot of option.
- Add option to `nix-prefetch-git` to switch to `nix-prefetch-zip`,
  in case if we want to fetch from github/gitlab/other place which
  provide snapshots.
- May be add some extra options and allow `nix-prefetch-zip` to 
  form urls from --site/--owner/--rev/...

> That way is actually simpler to use, and it doesn't add more binaries to the NixOS distribution. Also less code since most of this PR is actually argument parsing code that just passes the arguments on to `nix-prefetch-zip`

Want to keep this PR for discuss, then will close it myself.
