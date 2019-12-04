From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pytest: 5.2.4 -> 5.3.1
Date: Wed, 04 Dec 2019 13:56:17 +0000
Message-ID: <74917.c561656182@nixpkgs.nixlore.dev>
In-Reply-To: <74917@nixpkgs.nixlore.dev>
References: <74917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74917#issuecomment-561656182
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>how do you choose whether to go ahead or not.

So i touched again a topic that is missing a clear policy? I hoped this is just a simple update.

I think it's not an option to not update packages. We should automate the process as much as possible and make updating simple. And hopefully automate updating completely in the future. That is my vision.

In this case i would try to fix all breaking packages by updating them too.

I tried to build and test the depending packages with nix-review but the tool seems broken.

```
[davidak@ethmoid:~/code/nixpkgs]$ nix-shell -p nix-review --run "nix-review pr 74917"
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/74917/head:refs/nix-review/1
From https://github.com/NixOS/nixpkgs
 * [new ref]                 refs/pull/74917/head -> refs/nix-review/1
$ git worktree add /home/davidak/.cache/nix-review/pr-74917/nixpkgs b6284fd70f7b4435b58fe7f97532454aa23de327
Preparing worktree (detached HEAD b6284fd70f7)
Updating files: 100% (20399/20399), done.
HEAD is now at b6284fd70f7 libreoffice: use external Poppler 0.83 patch
$ git merge --no-commit 34b7bb566c712338b99edc780f4270d94c9f6c1b
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/davidak/.cache/nix-review/pr-74917/build.nix
error: syntax error, unexpected IF, expecting ID or OR_KW or DOLLAR_CURLY or '"', at /home/davidak/.cache/nix-review/pr-74917/build.nix:3992:21

https://github.com/NixOS/nixpkgs/pull/74917
197 package are marked as broken and were skipped:
AgdaSheaves TotalParserCombinators agdaBase aldor antimicro
...
12435 package failed to build:
AgdaStdlib DisnixWebService EmptyEpsilon R SDL SDL2 SDL2_gfx
...
error: build log of '/nix/store/nv7s4dkmk9gr8sp5d9qbp91k1z4bz33y-dumb-2.0.3.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/p2x22d5n39p6p5mp6jizizk0z5xzj3kj-dvc-0.24.3.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/1v81b5rdg5jqlb1kw4ykldg57jnimib7-dvc-0.24.3.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/d9h975vks4slzirvm5h9zy2g0q1688kq-dvd-slideshow-0.8.4-2.drv' is not available
...
```

How would you go further with pytest? Close this PR and wait for an important update? Wait for some time like 3 months?
