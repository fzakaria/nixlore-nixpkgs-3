From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Emacs package updates
Date: Sat, 16 Jan 2016 19:16:52 +0000
Message-ID: <12410.c172247507@nixpkgs.nixlore.dev>
In-Reply-To: <12410@nixpkgs.nixlore.dev>
References: <12410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12410#issuecomment-172247507
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not OK with me, because I have to keep regenerating the package set until I get one run where all the packages are available. If a single server times-out, I have to restart the whole run, which takes about an hour. This wasn't a problem when I was generating JSON because I could parse the JSON and keep old packages, but I need to generate Nix expressions directly because it's faster and Nix's JSON parser is wonky.

This can easily be solved by serializing the intermediate structures in
emacs2nix (I highly recommend `safecopy` and/or `acid-state` packages
here since they can implement all of that with a couple of lines of code
(Template Haskell FTW!) ++ a hopefully trivial merge function).

> > Which only means you're running from an SSD or a high speed RAID.
> 
> I'm running all these tests on my single-disk, 7200 rpm spinning-drive machine. On my laptop (SSD) everything is so fast it's meaningless.
> 
> > I'm pretty sure that parsing fairly huge files into ASTs (with an efficient memory allocator) and not evaluating those is much cheaper than walking kernel and disk structures (especially when seeking is not cheap).
> 
> I posted the data above that invalidates this assumption. I think you are underestimating the decades of work that has gone into optimizing filesystems compared to the small amount of work that has gone into optimizing Nix. Obviously there is a cost, but the cost _is_ less that you are saying.

I can be wrong of course, but I suspect that your test measures
something different from what you think it does. May I get the
"one-big-file" branch somewhere so that I could profile both with
`perf`?
