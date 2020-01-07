From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell/with-packages-wrapper.nix: install "doc" outputs
Date: Tue, 07 Jan 2020 00:49:31 +0000
Message-ID: <76842.c571381544@nixpkgs.nixlore.dev>
In-Reply-To: <76842@nixpkgs.nixlore.dev>
References: <76842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76842#issuecomment-571381544
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also it's usually worth trying the GitHub merge commit to test PRs. I think nix-review does this for you, but you can also use something like & test merge_commit_sha directly:

```
nix-build -E "(import (builtins.fetchTarball \"https://github.com/NixOS/nixpkgs/archive/$(curl https://api.github.com/repos/NixOS/nixpkgs/pulls/76842 | jq -r .merge_commit_sha).tar.gz\") {}).haskellPackages.ghcWithPackages (p: [p.conduit])"
```
