From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr, imlbase: unbreak on macOS
Date: Fri, 01 May 2020 00:49:39 +0000
Message-ID: <86329.c622195024@nixpkgs.nixlore.dev>
In-Reply-To: <86329@nixpkgs.nixlore.dev>
References: <86329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86329#issuecomment-622195024
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We shouldn't complicate merging master back into staging more than necessary

I was assuming that the person who would merge this, would also merge master to staging. Assuming there is no other conflict this could go as:
1. merge master to staging
2. merge this PR to master
3. merge master to staging again, get the conflict
4. `git checkout origin/staging -- pkgs/development/libraries/openexr/default.nix pkgs/development/libraries/ilmbase/default.nix`
5. `git merge --continue`
