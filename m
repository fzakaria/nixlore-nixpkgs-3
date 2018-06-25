From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-desktopitem: make genericName optional
Date: Mon, 25 Jun 2018 23:40:48 +0000
Message-ID: <26416.c400129168@nixpkgs.nixlore.dev>
In-Reply-To: <26416@nixpkgs.nixlore.dev>
References: <26416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26416#issuecomment-400129168
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it makes sense to do it in 2 different PRs but then simply merge them at the same time.

Would the second branch be based on master or on this branch?

If master, then there will be merge conflicts in `pkgs/build-support/make-desktopitem/default.nix` once this PR is merged.

If this branch, then the diff is going to be a bit deceiving until this PR goes through. Also, this branch is so old that we probably can't change all those files and expect to merge back into master without conflict.

My preference: merge this PR and then make a new branch off master to make the `${out}/share/applications` -> `${out}` change.
