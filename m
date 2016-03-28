From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 28 Mar 2016 13:12:24 +0000
Message-ID: <10851.c202386768@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-202386768
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request is now complete and good for review, with 3 added test cases, and 1 static analysis:
Test cases are checking:
- That the quick-fix does not change any of the hashes when no fixes are applied.  This is useful to guarantee that hydra would not recompile the world, if we are to build a security branch on top of the stable branch.
- That the aib-fix does not change any of the hashes when no fixes are applied.  This is useful to guarantee that users will not iterate over unpatched packages.
- That when the static analysis does not report any issues, then the security model is working as expected.  This ensure that we will only recompile the packages which have fixes, and that we will patch the packages which are depending on one of the fixed packages.

The static analysis is checking:
- That all Nixpkgs is in a good state to be patched with the algorithm present in this pull request.  It reports any violation to the hypothesis on which this model is based on.

cc @edolstra, @domenkozar and @peti.
