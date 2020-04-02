From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] llvmPackages_10: init at 10.0.0
Date: Thu, 02 Apr 2020 11:18:09 +0000
Message-ID: <84094.r386329272@nixpkgs.nixlore.dev>
In-Reply-To: <84094@nixpkgs.nixlore.dev>
References: <84094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84094#pullrequestreview-386329272
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff LGTM and the contents of `pkgs/development/compilers/llvm/10` are indeed the same as on master.

As this only adds new attributes there is additionally no chance of any breakage so I see no problem with merging this PR right away.

> @primeos Do we want to wait until Chromium 83 is released?

No need, it would actually best to merge this PR ASAP so that I can backport and test the required Chromium patches (including patches for some dependencies).

Edit: One thing I noticed is that you've already squashed all commits. AFAIK the normal approach would be to cherry-pick them individually, but since all original commit references are there I don't see any problems with this approach (it's probably cleaner anyway and I don't think we have any hard requirements regarding this - apart from the original commit references).

Reviewed-by: primeos <primeos@users.noreply.github.com>
