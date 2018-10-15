From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.5.1 -> 1.5.2
Date: Mon, 15 Oct 2018 16:33:02 +0000
Message-ID: <48128.c429923896@nixpkgs.nixlore.dev>
In-Reply-To: <48128@nixpkgs.nixlore.dev>
References: <48128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48128#issuecomment-429923896
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all for taking a look at this, I was really lost at how it could possibly be the case that MacOS computes a *different* checksum than on Linux.

As one could expect from their names, I just verified that `integrations` contains integration tests and is not required for build, while `vendor` contains various third-party library dependencies and is indeed required, and needs selective manual / automatic filtering.

For further testing / discussion, I pushed a new version with a extraPostFetch that deletes offending files and still seems to work for me.

Some kind of automatic mechanism in the fetch function would still help though, so that this won't return on the next release, and `nix-prefetch-git` gives the correct sha256 sum. This would lead to hard-to-detect problems though if some project uses / starts to use affected unicode regions in file names that *are* relevant for the build process.
