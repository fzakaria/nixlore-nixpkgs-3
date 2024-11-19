From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub is not reproducible when export-subst is used
Date: Tue, 19 Nov 2024 20:52:27 +0000
Message-ID: <84312.c2486729417@nixpkgs.nixlore.dev>
In-Reply-To: <84312@nixpkgs.nixlore.dev>
References: <84312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84312#issuecomment-2486729417
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~GitHub~ `git archive` and therefore GitHub does provide a clean tarball if you pass a tree hash instead of a commit hash.
This requires that you get the tree hash out of the commit using the API or git with shallow fetching.
Here's how to do it with git, which does not have strict rate limiting like the API.

```bash
commitHash=5e4fbfb6b3de1aa2872b76d49fafc942626e2add

git init repo
cd repo

# fetch the commit object
git fetch https://github.com/NixOS/nixpkgs --filter=tree:0 --depth=1 $commitHash

# get the tree hash from the commit hash. Note the `:`
treeHash=$(git rev-parse $commitHash:)

# get the tarball _without_ nasty transformations (and print the first paths)
curl -L https://github.com/NixOS/nixpkgs/archive/$treeHash.tar.gz | tar -zt | head -n 10
```

This may be faster than a completely git-based fetch.
