From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-hakyll: remove outdated patch.
Date: Fri, 27 Sep 2019 10:20:33 +0000
Message-ID: <69095.c535882697@nixpkgs.nixlore.dev>
In-Reply-To: <69095@nixpkgs.nixlore.dev>
References: <69095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69095#issuecomment-535882697
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjhoy The way I do it is to not use the channel but:

- clone the git repository `nixpkgs-channels`
- checkout the branch `nixpkgs-19.09-darwin`
- create your own custom branch, e.g. `custom-19.09`
- `git cherry-pick` the commits you need ontop of it

If you want to update, you can rebase the branch ontop of `nixpkgs-19.09-darwin`

That way you have one easy way to use arbitrary edits to Nixpkgs, that haven't made it into `master` or the channels yet.
