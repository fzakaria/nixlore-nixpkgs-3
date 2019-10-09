From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.1.6 -> 12.3.5, bundler: 1.17.2 -> 1.17.3
Date: Wed, 09 Oct 2019 09:12:30 +0000
Message-ID: <70216.c539913276@nixpkgs.nixlore.dev>
In-Reply-To: <70216@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216#issuecomment-539913276
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann Hm, it looks like the hash is different on macOS, for some reason? I can't reproduce this error on NixOS, at least. I also don't have any mac with just the right version of macOS at hand, so I can't verify that this is what happens. If this is the case, I think the reasonable thing to do is to limit `gitlab-workhorse`, and possibly the others, to `linux`; this is the restriction put on `gitlab` already and I don't see why you would want to host the other components on a different platform... That said, if `fetchFromGitLab` sometimes returns different hashes for different platforms, this should be investigated.
