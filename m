From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enabled CUDA support option
Date: Tue, 14 Apr 2020 08:37:32 +0000
Message-ID: <85193.r392702942@nixpkgs.nixlore.dev>
In-Reply-To: <85193@nixpkgs.nixlore.dev>
References: <85193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85193#pullrequestreview-392702942
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@alexanderwatanabe thanks a lot for caring about the CUDA integration here! However, I'm afraid you misunderstood the contribution process for `nixpkgs`. Let me try to clarify a few things:

* it's fine to file a PR **against** master. This is where all the development happens and the `nixos-unstable`-[channel](https://nixos.wiki/wiki/Nix_channels) is created from our `master`. Every "new" change should somehow land on master before appearing on stable branches.
* you should avoid though to push the changes to your fork's master, instead it's better to create a feature-branch from *your* master-branch for the following reasons:
  * if the branch name is a bit more descriptive it makes the merge-commit more descriptive as well
  * a lot of people have further customizations on their master or somehow rely on their fork's master which can be a problem if a maintainer pushes minor fixes to a contributor's master before merging a PR.
* In case you want to [backport](https://gist.github.com/grahamc/c60578c6e6928043d29a427361634df6#what-to-backport) your changes, please **don't** file your PR against `nixos-20.03`, but against `release-20.03` instead. The `nixos-*` branches are created automatically for our channels. You can read more about this on https://howoldis.herokuapp.com/

Does this help you? If not, feel free to ping me either here or in the IRC :)
