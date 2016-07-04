From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: remove extraneous output from JSON
Date: Mon, 04 Jul 2016 12:29:39 +0000
Message-ID: <16701.c230279611@nixpkgs.nixlore.dev>
In-Reply-To: <16701@nixpkgs.nixlore.dev>
References: <16701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16701#issuecomment-230279611
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well `pushd`/`popd` were only introduced a couple of weeks ago (and, I suspect, only merged in the last few days), so I don't know that there's any "previous behavior" to revert to.

As for whether `>/dev/null` would be the better thing?  I dunno---there are more instances of `1>&2` than there are of `>/dev/null`, so I just followed the majority usage, and I tend to err at least a little bit on the side of more diagnostics when things go wrong.
