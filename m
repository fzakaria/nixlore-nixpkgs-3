From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clean up branches
Date: Mon, 12 Mar 2018 16:05:27 +0000
Message-ID: <36755.c372364158@nixpkgs.nixlore.dev>
In-Reply-To: <36755@nixpkgs.nixlore.dev>
References: <36755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36755#issuecomment-372364158
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we start deleting branches, then our Git repo cannot be relied on anymore as a place where we can safely keep our sources. It means we should warn users that e.g. fetchFromGitHub might not work in the future because referenced revisions might disappear.

I personally would never rely on any nixpkgs branch to contain stable history except for a few select branches: master, release-*. Anything happening on other branches is not part of nixpkgs history as far as I'm concerned. Things not reachable from current, active branches "didn't happen".

RE: branches referenced by papers. Those branches could be replaced by tags. But I guess in this case it only shifts the problem from branches to tags. But IMHO, it's still better. Branches are expected to move, tags not. Stale branches provide little value. Also, for reproducibility you want a fixed point in history (tag) not a floating one (branch).
