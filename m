From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: optionally preserve directory symlinks
Date: Thu, 27 Apr 2017 15:49:21 +0000
Message-ID: <25148.c297755281@nixpkgs.nixlore.dev>
In-Reply-To: <25148@nixpkgs.nixlore.dev>
References: <25148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25148#issuecomment-297755281
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh I think certain setup scripts might depend on the existing behavior; plus, I don't totally understand the benefit of the existing behavior, but it looks like it was intentional, so I didn't want to mess with it.

It does look like the `-k` may have been added in error, though: [this commit](https://github.com/NixOS/nixpkgs/commit/186ed3bf8f2ef0454991025d0d09c2872580d63d) says `rsync contents with -keep-dirlinks`, but `--keep-dirlinks` is `-K`, not `-k`, at least according to my rsync's docs.
