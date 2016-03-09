From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] thttpd: update from 2.26 to 2.27
Date: Wed, 09 Mar 2016 13:33:11 +0000
Message-ID: <13775.c194297455@nixpkgs.nixlore.dev>
In-Reply-To: <13775@nixpkgs.nixlore.dev>
References: <13775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13775#issuecomment-194297455
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fsteinel oh no please do not squash your commits. I guess that you've incorrectly rebased your working branch. The best way to get this clean is by `cherry-picking` you update commit, something like this should work:

```
> git fetch $nixosUpstream
> git checkout $nixosUpstream/master # now you are on plain nixos master
> git checkout -b update/thttpd # create your on branch based on clean master
> git cherry-pick f81db73ef3e5e8380ea8bd9528b08ef3895aa4c1 # ref number of your update commit, I hope this is the right one
> git push origin master --force # force update your github clone + this pull request (use an extra branch the next time)
```

I assume that `origin` points to your github repo. Further you have to replace `$nixosUpstream` with the name of your upstream remote. If you haven't configured one yet you can do so by:

```
git remote add upstream https://github.com/NixOS/nixpkgs.git
```

This adds the upstream `nixpkgs` (this repo) as a remote named upstream.
