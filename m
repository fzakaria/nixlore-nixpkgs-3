From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to maintain a long-lived custom nixpkgs tree?
Date: Wed, 12 Jul 2017 12:42:13 +0000
Message-ID: <27312.c314757319@nixpkgs.nixlore.dev>
In-Reply-To: <27312@nixpkgs.nixlore.dev>
References: <27312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27312#issuecomment-314757319
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say that the path depends on the amount of changes needed to be upstream. So far I got away using (3) for non-upstreamable changes with (2ii) for the upstream-able changes (I'm very biased here since I have commit access).

Key point in deciding is that small, standalone PRs get merged fast to nixpkgs as they are also easy to isloate. We had lots of problem with people syncing up with nixpkgs and breaking things, as noone wants to dive into the huge chuck of code changes.

I realize that for Pharo PR this is not helpful, as the amount of changes is non trivial. What really helps is splitting off anything that can be done without a bump and then all changes that are required for a bump in separate PR.

For things that I do maintain a fork - for example Hydra, I sync my branch on top of X hydra commit and merge in my pull requests. That turned out to work ok-ish.

*I hope this was useful :)*
