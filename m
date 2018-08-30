From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] firefox-esr-52: remove, it's EOL around now
Date: Thu, 30 Aug 2018 23:08:21 +0000
Message-ID: <45787.c417496203@nixpkgs.nixlore.dev>
In-Reply-To: <45787@nixpkgs.nixlore.dev>
References: <45787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45787#issuecomment-417496203
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji

> Looks like it fetches the complete source from SLNOS.

Yes, torproject doesn't distribute source tarballs and maintaining a single git repo is simpler than fetching git sources from torproject and then separately fetching patches from GitHub (also, SLNOS uses a custom `fetchFromGitHub` that compares tarballs produced by the normal `fetchFromGitHub` and the results of `fetchgit` (followed by git-archive and unpack to replicate what GitHub does) from several mirrors, including SLNOS own internal mirrors, just in case one of them ever decides to become evil or gets hacked, that would be harder to replicate with a tarball + patches strategy).

It's trivial to verify that there's nothing evil in that repo by adding a clone url from https://gitweb.torproject.org/tor-browser.git/ as a remote, fetching it, checking out the common parent, reverting the patches SLNOS changes claim to revert in the commit messages, and looking at the diffs. I do that myself on each update (a bit more efficiently, though, I did that once and now I just look at the diff between diffs), just in case SLNOS maintainer ever decides to become evil or gets hacked.

@vcunat

Personally, I vote for keeping 52, eventually marked insecure, as long as it's feasible to maintain the expression.
