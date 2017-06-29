From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs Contributors Guide refers to unquoted variables
Date: Thu, 29 Jun 2017 11:42:15 +0000
Message-ID: <26951.c311941905@nixpkgs.nixlore.dev>
In-Reply-To: <26951@nixpkgs.nixlore.dev>
References: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951#issuecomment-311941905
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>For example, we could have a review rule where you cannot say "$out is not quoted", but at the same time allow the opening of PRs fixing such problems in reasonable chunks at a time.

Quoting `$out` doesn't help much except as a style cleanup; if we want to ever fix the actual problem, we need to have some solution to the `CFLAGS` question which would also be not horrible speed-wise and maintenance-wise. I am not sure there is a solution that will reach consensus support on both criteria at once (and without such support I predict that the solution will drown in the discussion if the improved correctness is worth the cost).
