From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a script to add git branches for each channel.
Date: Wed, 17 Dec 2014 19:22:36 +0000
Message-ID: <5362.c67377227@nixpkgs.nixlore.dev>
In-Reply-To: <5362@nixpkgs.nixlore.dev>
References: <5362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5362#issuecomment-67377227
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We cannot prevent people from committing on those branches.

We can force push the update of these branches.  Anybody making / merging commits there would just see his commits being discarded.

Having multiple remotes with a read-only one would be confusing.  A lot of new git users have no idea how to add another remote in a repository, or even what a remote is.

> GitHub will notify people about commits on those branches, so everybody will be spammed multiple times about a change.

And as we are not supposed to commit/merge to these branches, we can warn and cherry pick the changes if needed.  Also, when a branch is updated, does that email everybody with the changes of the branch location, as these are not exactly commits?

> Updating the branches should really be done by the channel mirror script.

I agree, but we can either speak of what we would ideally want to do, or do something which can be a step closer to what the ideal would be.

In any case, this script would be useful for any NixOS / nixpkgs developer, and potentially some users.
