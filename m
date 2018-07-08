From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 2.2.123200.0405 -> 2.2.128100.0627
Date: Sun, 08 Jul 2018 03:50:56 +0000
Message-ID: <42742.c403260233@nixpkgs.nixlore.dev>
In-Reply-To: <42742@nixpkgs.nixlore.dev>
References: <42742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42742#issuecomment-403260233
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Closure size is now twice as large (667 Mb vs 342 Mb). Largest space-takers now:

While that is technically true, Qt and its dependencies are very likely to already exist on a machine on which somebody wants to use zoom-us so the effective change in closure size is actually a net decrease in closure size.

As ttuegel pointed out in the referenced commit, we definitely want to use our version of Qt rather than a vendored version.
