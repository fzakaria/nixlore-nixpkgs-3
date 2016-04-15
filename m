From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgitLocal uses an incorrect way to get the git directory
Date: Fri, 15 Apr 2016 13:48:35 +0000
Message-ID: <10873.c210470598@nixpkgs.nixlore.dev>
In-Reply-To: <10873@nixpkgs.nixlore.dev>
References: <10873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10873#issuecomment-210470598
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a better and more functional way of doing it is to put a `git-archive` export of `HEAD` into the store, and then generate a patch from a `git diff HEAD` (which also gets put into the store). This involves no changes to the `.git` directory, not even temporary ones.

Also, the current method of using `git add .` can bring a _lot_ of irrelevant crud (eg test data) into the git repo and also into the store. Putting `HEAD` into the store potentially avoids a lot of churn since presumably the developer is making changes in the working directory but not committing them while they get something working. The patches will change, but they're only small. The majority of the source files won't be changing, so the git export in the store will have the same hash and won't need to get recreated.

Diffing against `HEAD` doesn't pick up new files, so a possible refinement is to generate two patches, one between `HEAD` and the index (ie `git diff --cached`) and one between the index and the working directory (ie `git diff`). If the developer has a new file, they can add it to the index with `git add -A`, which will make it show up in the diffs.
