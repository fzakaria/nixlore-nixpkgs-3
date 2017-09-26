From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Idea: separate directory for each node package instead of using single `node-packages.nix`
Date: Tue, 26 Sep 2017 03:39:17 +0000
Message-ID: <28009.c332077461@nixpkgs.nixlore.dev>
In-Reply-To: <28009@nixpkgs.nixlore.dev>
References: <28009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28009#issuecomment-332077461
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I don't think that for most of those PRs, updating so many packages was intended or desired. With our Node packages, at least, the _only way_ to add a new package (the one described in the [README](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/README.md)) involves updating *all* of the packages in nodePackages. Sure, we want to update our generated packages regularly in order to get maintenance updates, but don't we want more control than that?

Another problem is that when a simple update (adding a package, even if it has no dependencies), generates a ton of other package changes, Nixpkgs project members sometimes get nervous about merging those commits. And for contributors, that amount of update churn on adding new packages means that every time one Node package is updated, all the other outstanding PRs adding or updating Node packages have to be rebased/regenerated and pushed again.

@svanderburg Node 8 is entering LTS in a few weeks and I think I saw that you're already working on some packaging infrastructure for it (updating `node2nix`, among other things). Do you know yet whether we'll get a nodePackages_8_x that works the same way as the others, or is this the time to shift away from having a single, giant, unified package set for Node?

(Sorry if this feels like piling on when you've already got that other work in front of you.)
