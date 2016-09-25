From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Sun, 25 Sep 2016 22:32:40 +0000
Message-ID: <18934.c249450920@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249450920
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to me that the argument for keeping them is the same as the argument for using Nix in general: a declarative specification of what is installed, and especially if one uses melpa packages, the ability to roll-back from upgrades that break things.

The first point (a declarative specification) is now accomplished by Emacs alone, in my opinion. I hadn't considered the roll-back feature that Nix provides. I've never used it for Emacs myself because it would require rolling back my entire system. I also can't think of a time when something was so broken I would consider it. I can see why that would be a desirable feature, though. You _can_ accomplish this by keeping your `~/.emacs.d/elpa` under version control, although I acknowledge that may be undesirable for other reasons.

> If your only concern is effort in keeping them up to date, then I would be happy to take on that task; the fact is, I've been regenerating them every week or two for the last few months anyway, I've just not necessarily submitted the changes out of a desire to avoiding excessive churn and/or too many requests for you to merge stuff. In fact, I finished regenerating a new package set about 15 minutes before I saw this issue.

It's certainly the case that I don't update them as often as I should, and this is only going to get worse now that I don't use them. That's not my only concern, though. As you pointed out, there is a huge amount of churn because packages are updated very quickly. Our generated packages are almost always out of date. I also question if this is good stewardship of our community's resources. I already had to disable Emacs packages on Hydra; is it a good use of bandwidth to continue distributing the expressions in the channel?
