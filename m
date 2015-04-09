From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt: build with -pipe for some amount of parallelism
Date: Thu, 09 Apr 2015 23:59:39 +0000
Message-ID: <7277.c91384046@nixpkgs.nixlore.dev>
In-Reply-To: <7277@nixpkgs.nixlore.dev>
References: <7277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7277#issuecomment-91384046
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intermediates still need to be written to disk. I haven't measured, but
I recently put /tmp on tmpfs and builds seem noticeably faster.
On Apr 9, 2015 3:26 PM, "Thomas Tuegel" notifications@github.com wrote:

> I've done no testing, but I only expect the compilation and linking stages
> to have larger memory consumption, so it shouldn't be so bad, as linking is
> typically a separate command anyway.
> 
> I also have done no testing, but: the intermediate files (whose creation
> -pipe prevents) will probably be in cache anyway, so I'm not convinced
> that memory usage will increase substantially. There shouldn't be any
> problems unless the intermediates exceed available RAM, but if your build
> starts to swap, you're hosed anyway.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/7277#issuecomment-91360281.
