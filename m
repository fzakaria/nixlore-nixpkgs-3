From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get error building gitAndTools on macOS
Date: Sun, 20 May 2018 01:27:58 +0000
Message-ID: <40783.c390450842@nixpkgs.nixlore.dev>
In-Reply-To: <40783@nixpkgs.nixlore.dev>
References: <40783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40783#issuecomment-390450842
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem you're experiencing is that one of the many packages in the `gitAndTools` attribute set doesn't build on darwin in current master. (`git-dit`, `git-annex` and `git-codeowners` as from your logs). While this certainly needs fixing, you probably only want to install `nixpkgs.gitAndTools.gitFull` or `nixpkgs.gitAndTools.gitMinimal`, and not the entirety of all git-related tools.
The former includes GUI and SVN support: https://github.com/NixOS/nixpkgs/blob/7610c10143ad202a3024c0735fec145c48a7d108/pkgs/applications/version-management/git-and-tools/default.nix#L39-L43 
To see what `gitAndTools` includes, you can use the search subcommand: `nix search gitAndTools`.
I personally think that the way the git-related tools are currently aggregated in `gitAndTools` adds a confusing additional layer of complexity; we should probably get rid of this additional hierarchy.
