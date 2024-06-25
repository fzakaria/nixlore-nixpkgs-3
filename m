From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-staging: a release set for the staging branch
Date: Tue, 25 Jun 2024 08:31:04 +0000
Message-ID: <43618.c2188302281@nixpkgs.nixlore.dev>
In-Reply-To: <43618@nixpkgs.nixlore.dev>
References: <43618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43618#issuecomment-2188302281
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The aim is to test the `staging` branch before it is merged into `staging-next` at which points more builds are run.
> 
> I believe this approach is fundamentally wrong.
> 
> You need to first do the merge and then do fixes in `staging-next`. That's related to the whole reason why `staging-next` exists. You can't "work" on `staging`, because it is receiving mass rebuilds at any moment (like when you're working on your fixes) and some of these mass rebuilds might even conflict with your fixes or introduce new big problems (though of course we're trying to avoid such merges).

Agreed. I think it would make sense though to build at least stdenv in staging automatically, because it would help to for people doing some basic tests in staging. Building stdenv shouldn't require to much build time overall because it often depends on packages building in serial, but it would greatly reduce the tail latency for people that want to do some minor sanity checks before merging their changes.
