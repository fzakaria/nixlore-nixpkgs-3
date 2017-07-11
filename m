From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When to rebase, and when not to?
Date: Tue, 11 Jul 2017 11:33:19 +0000
Message-ID: <27298.c314415968@nixpkgs.nixlore.dev>
In-Reply-To: <27298@nixpkgs.nixlore.dev>
References: <27298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27298#issuecomment-314415968
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no interest in maintaining my own branch for my own use, nor do I consider my branches long running in any way.

I'm in the opposite situation. I want to have my own "production" branch that is conservative about merging "background" changes (e.g. pulling from nixpkgs master) but is eager to merge especially relevant changes (e.g. bleeding edge packages for software that I am packaging myself.)

This is simple in the distributed model. I make my changes on topic branches based on the latest stable release of nixpkgs (common ancestor of both master and my own production branch) and then I both PR that upstream and, without waiting, merge it directly into my own production branch. Later the change will land on master, and I will pull that, and Git will take the commit-id into account when making the merge (important if there have been follow-on changes on master and/or my branch.)

This is hard in the centralized model though. The difference is that when I pull my own change from master it will have a new Git history and Git will have no idea how to resolve any differences that it finds. So I will have to manually resolve any conflict somehow which is time consuming and error prone.

So, it's not my decision to make, but from my perspective if I can't trust my commit IDs to be stable then it is a disincentive to push changes upstream because the benefit of sharing development with other people is offset but the challenge of keeping in sync with their changes.
