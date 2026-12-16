From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Identify blocking issues and build failures for Git v3
Date: Wed, 16 Dec 2026 16:09:53 +0000
Message-ID: <571767.c7777401502@nixpkgs.nixlore.dev>
In-Reply-To: <571767@nixpkgs.nixlore.dev>
References: <571767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571767#issuecomment-7777401502
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should probably update this! I've been pulling at a few threads here.

Obvious thing is just running as many test suites as I can with an overlay enabling Git's breaking changes. That has produced a lot of the problems in the parent tracking issue.

I've also been working on a temporary branch at https://github.com/me-and/nixpkgs/tree/fetchgit-extensive-test. That has two significant changes: 

- It changes the name that any `fetchgit`-based derivation will use, so I can be sure any sources are being downloaded using fetchgit rather than using a cache
- It adds `tests.fetchgit.manyPackages`, which recurses through the entire Nixpkgs package set looking for packages with `src` or `srcs` attributes that use `fetchgit`. This means running something like `nix-fast-build -A tests.fetchgit.manyPackages --file .` will attempt to build almost everything that's currently using `fetchgit`.

A lot of the problems with fetching sources seem to be sites that are just offline in one way or another. A good number of them are due to them using `fetchDotGit` and therefore hitting #571319; at least some of those are being fixed by #598551.
