From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.12 base: Add patch to fix QTBUG-73459
Date: Fri, 28 Jun 2019 21:47:33 +0000
Message-ID: <63775.c506886891@nixpkgs.nixlore.dev>
In-Reply-To: <63775@nixpkgs.nixlore.dev>
References: <63775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63775#issuecomment-506886891
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know yet the exact policies of NixOS backporting and I don't know, whether Qt 5.12.4 would get backported onto 19.03. But nevertheless after reading through the threads regarding the update of Qt 5.12, I guess it won't happen because of the required labor.

I expect Qt 5.12.4 to be backported into NixOS 19.03, but I don't know when it will be in `master` so that it *can* be backported. So, I would support including this patch.

The workflow for this kind of change is: This change should go into `staging` (instead of `release-19.03`). Once it is merged, it should be backported to `release-19.03` in a separate pull request using `git cherry-pick -x`. The changes to `staging` will eventually make it into `master` (it's also needed there for now). The rationale for this is that we would prefer that the release branch not diverge from `master`: the `master` branch has changes not in the release branch, but not vice versa.
