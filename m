From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.18
Date: Mon, 02 Dec 2013 16:08:50 +0000
Message-ID: <1317.c29630372@nixpkgs.nixlore.dev>
In-Reply-To: <1317@nixpkgs.nixlore.dev>
References: <1317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1317#issuecomment-29630372
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so do I get it right that there are CVEs fixed that haven't been yet addressed in master/stdenv-updates? I think we should find patches for the CVEs and apply those immediately to master (and release-13.10), if such patches exist (I suppose other distros also use and test them).

_(a side issue, but related)_

OK, now that we have the stable-branch concept, I expect that less tested changes (even stdenv-changes) could be merged more often. It would be ideal to have just small topic branches (preferably short-lived), only for the reason to make Hydra build all, so we can see build regressions and make testing possible for those who don't want to rebuild.

Would it be possible that Hydra did such automated rebuilds? E.g. we could have "test/*" branches, which would get picked-up when created and built (with low priority); also the same for pull requests would be IMO very useful.
