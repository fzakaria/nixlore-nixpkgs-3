From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update heimdall to 1.4.1
Date: Wed, 21 Jan 2015 11:13:45 +0000
Message-ID: <5860.c70820585@nixpkgs.nixlore.dev>
In-Reply-To: <5860@nixpkgs.nixlore.dev>
References: <5860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5860#issuecomment-70820585
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I don't care much whether you use fetchFromGitHub or a github releaseball to download a tagged release, since both should have the same corresponding rev and download the same archive. That said some repo owners are sloppier than others and/or use github for development but not releases, and yes @iElectric is correct in that you should prefer to use the releaseball instead, since these might not be the same. It is also the case that you shouldn't packaged stuff without a release, though sometimes the version has been written in a commit message or an updated changelist, there wasn't a tag created and there wasn't a releaseball. Hence the need for fetchFromGitHub, which just downloads the archive, or fetchgit, which downloads any git repo.

Looking at Heimdall you can use either and there is no need for change, since the developer is not sloppy and both resolve to the same archive. You can verify this by looking at the fetchFromGithub function in all-packages.nix.
