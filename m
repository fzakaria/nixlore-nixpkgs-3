From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: fix source file hash
Date: Sat, 26 Nov 2016 15:50:56 +0000
Message-ID: <20700.c263070379@nixpkgs.nixlore.dev>
In-Reply-To: <20700@nixpkgs.nixlore.dev>
References: <20700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20700#issuecomment-263070379
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat We've created staging-16.09 for #18522. We shouldn't use that branch too often or maybe even remove it. It was useful for that PR because we had to check for newly failing builds before pushing that change to 16.09. Most backports that yield full rebuilds for 16.09 should be pretty safe, though, so we could just push to the release branch.

Maybe it would make sense to wait for all packages (or all hydra jobset evaluations for a branch/commit) to be built before releasing a new channel version? Right now we wait for NixOS tests to succeed which is fine for master but not so much for stable because people probably don't want to compile software when they update their stable channels.
