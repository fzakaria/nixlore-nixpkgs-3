From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove uses of gzip that might capture build time
Date: Tue, 20 Dec 2016 22:11:06 +0000
Message-ID: <21306.c268374069@nixpkgs.nixlore.dev>
In-Reply-To: <21306@nixpkgs.nixlore.dev>
References: <21306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21306#issuecomment-268374069
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c the determinism PR contains a fake date utility, I've been tinkering with wrappers along the same vein, so I think that'd be a good route to go (I was a little surprised the current PR was merged, tbh :)). That said, the question is really if somebody will commit to writing, testing, and getting a better solution merged ... If we have to wait 2 more years for a perfect solution to materialize I'd rather go ahead with patching stuff.

It also occurs to me that many uses of gzip are to compress man pages, which I expect would otherwise be handled properly by the compress-manpages phase hook ...
