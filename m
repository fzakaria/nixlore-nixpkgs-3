From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs improvements
Date: Thu, 31 Aug 2017 17:48:59 +0000
Message-ID: <28621.c326372157@nixpkgs.nixlore.dev>
In-Reply-To: <28621@nixpkgs.nixlore.dev>
References: <28621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28621#issuecomment-326372157
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I hadn't thought of the setuid/strace interaction, but it makes sense.

The problem with adding debug code is that I have to redownload the entire set of dependencies for all of ipfs every time, because the way the build works is the hash is computed over the entire set (and the fuse mount code is a dep) and there's no opportunity during the build for patching, unless I'm overlooking that feature in `gx`. On top of that, for each change of a dep, I need to patch the code, then replace the old ipfs hash with the newly computed one. It's totally maladapted to Nix.

You can see what I mean here: https://github.com/elitak/nixpkgs/commit/04b020013106acfc991590c970a4a61ced7b342e

That `sed` command needs to be adjusted to find and replace the new hash of the patched dep each time I make a change. Am I missing an obviously better way?

Not only does this make debugging extremely tedious, but it's pretty important we have a simpler way to patch things build with `gx` downstream for compatibility purposes.
