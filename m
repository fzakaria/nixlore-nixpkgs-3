From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow (possible infinite recursion) depending on type of git checkout
Date: Mon, 13 Jul 2020 20:58:33 +0000
Message-ID: <42379.c657790369@nixpkgs.nixlore.dev>
In-Reply-To: <42379@nixpkgs.nixlore.dev>
References: <42379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42379#issuecomment-657790369
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current workarounds:

- Patch commitIdFromGitRepo functionality out completely, like @erictapen [does](https://github.com/NixOS/nixpkgs/issues/42379#issuecomment-606338527)
- Reduce the number of refs in your nixpkgs checkout, e.g. by removing no-longer-needed remotes, running `git remote prune $(git remote)` and deleting no-longer-needed local branches
