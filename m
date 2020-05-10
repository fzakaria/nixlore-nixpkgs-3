From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Preserve environment variables from the parent image on dockerTools.buildImage
Date: Sun, 10 May 2020 22:23:34 +0000
Message-ID: <87253.c626398777@nixpkgs.nixlore.dev>
In-Reply-To: <87253@nixpkgs.nixlore.dev>
References: <87253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87253#issuecomment-626398777
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked at old PRs and found this from 2018! #37760.

Sorry @bjornfor , I missed that. You are right, it's almost the same with this one.

I read the discussion there, and I still think merging this PR is worthwhile. I guess that was the final decision on that PR anyway, just the author has lost interest.

Also, one thing worth mentioning is that the inheritance of other variables (volumes, labels etc) is not that simple, because as far as I can see there are subtle nuances between the way they are inherited (eg. https://github.com/moby/moby/issues/5147). So, I think the proper solution would either:

* Figure out the inheritence rules per variable basis and implement them. This might take a lot of effort and significantly increase the code complexity.
* Re-use `docker` as a library (as we do with `tarsum`) to create the manifest of the child layers. I do not know if it is possible, and it'd probably still be at least as complex as the current solution.

So, in short I still think this PR is useful alone (as the original one).
