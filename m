From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldgallery: init at 2.0
Date: Fri, 01 Jan 2021 15:36:04 +0000
Message-ID: <86599.c753330318@nixpkgs.nixlore.dev>
In-Reply-To: <86599@nixpkgs.nixlore.dev>
References: <86599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86599#issuecomment-753330318
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada wrote:
> Code looks good, but build is failing (`nixpkgs-review`):
> 
> ```
> error: anonymous function at /home/thiagoko/.cache/nixpkgs-review/pr-86599-1/nixpkgs/pkgs/development/node-packages/node-env.nix:3:1 called without required argument 'util-linux', at /home/thiagoko/.cache/nixpkgs-review/pr-86599-1/nixpkgs/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix:8:13
> (use '--show-trace' to show detailed location information)
> nix eval --json (import /nix/store/rlqba15z5wcnh7msqq94jddxjswk2032-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/nix/evalAttrs.nix /run/user/1000/tmp6b8iseyh) failed to run, /run/user/1000/tmp6b8iseyh was stored inspection
> https://github.com/NixOS/nixpkgs/pull/86599 failed to build
> $ git worktree prune
> ```

This seems to be due to https://github.com/svanderburg/node2nix/issues/213.
I modified the generate.sh script accordingly to fix the package in the meantime.

@cdepillabout wrote:
> Are you still hoping to get this into nixpkgs?
> I guess this is just ready for a final review and hopefully a merge-in?

Yes, it builds and should now be ready.
