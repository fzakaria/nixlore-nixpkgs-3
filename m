From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a script to add git branches for each channel.
Date: Wed, 17 Dec 2014 18:56:03 +0000
Message-ID: <5362.c67373009@nixpkgs.nixlore.dev>
In-Reply-To: <5362@nixpkgs.nixlore.dev>
References: <5362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5362#issuecomment-67373009
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Parsing https://nixos.org/channels/ looks very fragile.

Yes, but this is the fastest way I found to do it without pulling multiple MB for only fetching 8 digits.

> Why not just update all release-\* branches?

Because, as a NixOS developer I care about the unstable branch to test my modifications without having to rebuild the world on my own.  Thus, rebasing my work on top of these branches is better as I will only have to rebuild derivations caused by my changes.

Note that this script does not upload anything, it just add channels/\* branches to the local repository.
