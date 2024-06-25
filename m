From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-staging: a release set for the staging branch
Date: Tue, 25 Jun 2024 08:20:53 +0000
Message-ID: <43618.c2188274490@nixpkgs.nixlore.dev>
In-Reply-To: <43618@nixpkgs.nixlore.dev>
References: <43618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43618#issuecomment-2188274490
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The aim is to test the `staging` branch before it is merged into `staging-next` at which points more builds are run.

I believe this approach is fundamentally wrong.

You need to first do the merge and then do fixes in `staging-next`.  That's related to the whole reason why `staging-next` exists.  You can't "work" on `staging`, because it is receiving mass rebuilds at any moment (like when you're working on your fixes) and some of these mass rebuilds might even conflict with your fixes or introduce new big problems (though of course we're trying to avoid such merges).
