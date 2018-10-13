From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xorg: allow overriding via overrideScope'
Date: Sat, 13 Oct 2018 04:38:35 +0000
Message-ID: <45328.c429510550@nixpkgs.nixlore.dev>
In-Reply-To: <45328@nixpkgs.nixlore.dev>
References: <45328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45328#issuecomment-429510550
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very confused by this. I don't see any merge conflicts when doing a merge locally, yet somehow GitHub's automatic merge is failing. ~I'm guessing whatever is causing the merge conflicts is also causing the mass rebuild tags. Assuming ofborg builds the GitHub automatic merge, then it will be building this old version:~
```
$ git fetch origin pull/45328/merge && git log -1 FETCH_HEAD
commit c03453c1270eb1405b6d5687b74e284c2c185834
Merge: f799dff21bd 1b748ec40ea
Author: Andrew Childs <lorne@cons.org.nz>
Date:   Sun Sep 23 12:10:31 2018 +0000

    Merge 1b748ec40ea89b344dc20fae33fda3f3dc28897c into f799dff21bd70738a0724419752dbb8d9ed3ce6b
```
For reference:
- current master: 9179c1449db7b868504551cff9972acf6c1ce4f9
- current PR with dummy commit: 0e88495e3eb8a602b58c50331995e1af0b96ef4f
- current PR without dummy commit: b663eb04e5146bc7e64fa9613a3706393e9ae3e2

*Edit*: Looks like OfBorg does the merge itself, and that determines the "merge conflict" label, so the GitHub merge commit shouldn't affect anything

*Edit*: The set of changed paths reported by "grahamcofborg-eval" (currently https://gist.github.com/GrahamcOfBorg/5c9cb2b43fe3db93c82b688dff6a75be), is also very short.
