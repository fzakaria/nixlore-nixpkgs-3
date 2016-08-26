From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] keepassx2-http: init at 2.0.2 | github fork with http-module
Date: Fri, 26 Aug 2016 10:45:57 +0000
Message-ID: <17778.c242698423@nixpkgs.nixlore.dev>
In-Reply-To: <17778@nixpkgs.nixlore.dev>
References: <17778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17778#issuecomment-242698423
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops! :)

Don't worry there are multiple ways to solve that issue. First of all you need to know that `git reflog` is your friend, it keeps a log of the most recent HEAD commits so even if you rewrite history and delete everything you can call `git reflog`, find one of your old commits and check that out in a new branch.

In that case what I would to is call `git rebase -i origin/master`, it should open an editor where you'll see all these commits listed. Remove all the commits except the last one, save, let git do it's magic. `git push -f` and you should be good.

I made a local backup of your branch in case that doesn't work out.
