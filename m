From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] keepassx2-http: init at 2.0.2 | github fork with http-module
Date: Thu, 25 Aug 2016 19:38:02 +0000
Message-ID: <17778.c242511249@nixpkgs.nixlore.dev>
In-Reply-To: <17778@nixpkgs.nixlore.dev>
References: <17778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17778#issuecomment-242511249
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can sort it out by resetting on the latest upstream-master and cherry-picking your commit. So, something like:
0.  Make a copy (by copying the .nix away outside the git tree) just in-case...
1. `git log` to find your commit's hash
2. `reset --hard upstream-master`
3. `git clean -d -f` to delete any leftovers.
4. `git cherry-pick your-commit-hash`
5. verify it's all in working order and push.

:put_litter_in_its_place:

This should work. Worse case scenario, you'll use the backup to re-commit and push on the same branch so the PR should still update right... Should... :D
