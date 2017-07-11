From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When to rebase, and when not to?
Date: Tue, 11 Jul 2017 11:23:55 +0000
Message-ID: <27298.c314414061@nixpkgs.nixlore.dev>
In-Reply-To: <27298@nixpkgs.nixlore.dev>
References: <27298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27298#issuecomment-314414061
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking a big step back for a moment if I may...

I’d say the fundamental question is whether nixpkgs uses a _distributed_ development model or require a _centralized_ one.

In the distributed model every branch is first-class and can merge with any other branch. This is what Linus advocated for in his [Google talk on Git](https://www.google.ch/url?sa=t&rct=j&q=&esrc=s&source=web&cd=1&cad=rja&uact=8&ved=0ahUKEwjF_Jq7joHVAhUB5xoKHbUzDlwQyCkINDAA&url=https%3A%2F%2Fwww.youtube.com%2Fwatch%3Fv%3D4XpnKHJAok8&usg=AFQjCNGiHHfxMwCE91ugpoURPqIgfdwnHQ) and this is the way Linux works. If you want to work this way then you need to be careful to [follow special rules to preserve history](http://www.mail-archive.com/dri-devel@lists.sourceforge.net/msg39091.html) in the form that Git needs to perform merges effectively. This can be summarised as “never squash or rebase a commit that has been made available to merge.” (You can still squash/rebase changes that you have not published, or that you have published with a suitable “don’t merge this branch yet” disclaimer.)

In the centralised model the master branch (and a few others) is special. Commits are considered as ephemeral drafts until they land on master, at which point they become permanent and available to merge. This means you can freely squash/rebase any branch that has not been merged by master - it’s only a draft. It also makes master into a bottleneck where changes have to land before they can be more widely adopted.

That’s all to a first approximation. There is a bit of wiggle room in each model, but basically bad things happen if you try to do both at the same time e.g. tricky merge conflicts where Git has lost track of which changes should take precedence.

So - I’d say the big question is whether nixpkgs is using the distributed or the centralised model. The squash/rebase policy should follow from this decision.
