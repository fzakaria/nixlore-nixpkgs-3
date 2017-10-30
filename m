From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: fix hash
Date: Mon, 30 Oct 2017 17:30:51 +0000
Message-ID: <30982.r72920096@nixpkgs.nixlore.dev>
In-Reply-To: <30982@nixpkgs.nixlore.dev>
References: <30982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30982#pullrequestreview-72920096
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This solution is incorrect because the hash of the archive will continue to change. Use `fetchFromGitHub` for GitHub archives (and `fetchpatch` for GitHub patches). (`fetchzip` also produces stable hashes, but its nix store path is unreadable, e.g. `/nix/store/…-v0.25.1`.)
