From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 21 Jul 2019 07:47:14 +0000
Message-ID: <60788.c513531805@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-513531805
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another restriction with gemset.nix is that the tool generating it requires an internet connection, because the Gemfile/Gemfile.lock doesn't contain usable hashes. So while yarn.nix contains the same information as yarn.lock (and can be generated without an internet connection), gemset.nix contains additional information pulled from the internet (the hashes of all dependencies).
Even for yarn.nix there is another problem: Git dependencies don't have a hash in yarn.lock, the builtin fetchGit function doesn't work on Hydra, and fetchgit requires a hash again which is not contained in the mastodon sources.

I have spent a lot of time thinking through this and we will always need a manual step outside the build to prepare the mastodon source. (but of course it could be a lot easier if all the tooling like bundix and yarn2nix was available in nixpkgs with the correct patches and the changes needed to make the mastodon depnedencies processable by our tooling could be minimalized).
