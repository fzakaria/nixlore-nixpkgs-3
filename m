From: "monacoremo" <monacoremo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: split the (mostly empty) runtime dependencies of static builds into a separate output
Date: Sun, 23 Aug 2020 12:38:24 +0000
Message-ID: <87879.c678769355@nixpkgs.nixlore.dev>
In-Reply-To: <87879@nixpkgs.nixlore.dev>
References: <87879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87879#issuecomment-678769355
X-GitHub-Login: monacoremo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 @peti I believe this PR should be a no-op for non-static builds and all tests should pass, is there a way to re-trigger the test suite?

Do you have any comments on this PR? Happy to work on improving it!

As described above, we are successfully using this patch in [PostgREST](https://github.com/PostgREST/postgrest/blob/master/nix/patches/nixpkgs-openssl-split-runtime-dependencies-of-static-builds.patch), it significantly reduces the closure size of the static build from >13mb to 4mb.
