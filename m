From: "antislava" <antislava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Sat, 08 Dec 2018 01:42:48 +0000
Message-ID: <49862.c445419364@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-445419364
X-GitHub-Login: antislava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij  I meant exactly this thing you mentioned above:
> In practice switching from `fetchgit` to anything else triggers a rebuild anyway because, e.g. tarballs are usually produced by `git-archive`

In my (limited) experience switching from a github repo and fetchFromGitHub to its `git clone --mirror` and `builtins.fetchGit` *did* produce the same store paths and *didn't* cause rebuilds, i.e. the desired behaviour which I didn't take for granted. I guess you have more experience, in particular when this is not the case (my scope was mainly haskell projects so far).

On the second point, I thought that e.g. `fetchTarball` and `nix-prefetch-url` commands (which I call from `make` in my workflow to produce json files to be imported by nix, to avoid having explicit hashes in my `nix` files/logic) *did not* have the optional `name` argument, which would then be added to the store paths to make them more *informative*. If I am wrong then I (personally, at least) do see this issue as closed. Otherwise, I wonder if such an optional argument could be added (and then it wouldn't have to cause any massive rebuilds, would it?).
