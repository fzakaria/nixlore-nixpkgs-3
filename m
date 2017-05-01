From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luasec: Use old 0.6pre version for lua 5.1
Date: Mon, 01 May 2017 15:03:23 +0000
Message-ID: <25388.c298349591@nixpkgs.nixlore.dev>
In-Reply-To: <25388@nixpkgs.nixlore.dev>
References: <25388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25388#issuecomment-298349591
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, downgrading luasec would fix the problem.  But as it turns out, the actual problem was that I didn't to change the sha (I suspect copy/paste failure) when I bumped the version of prosody, and ended up building from the 0.9.10 code which was still broken.

So #25394 should fix this more simply by just cherry-picking the version bump.
