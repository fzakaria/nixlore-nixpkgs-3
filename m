From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Don't fail on haskell configure warning
Date: Fri, 14 Dec 2018 17:37:50 +0000
Message-ID: <51971.c447397297@nixpkgs.nixlore.dev>
In-Reply-To: <51971@nixpkgs.nixlore.dev>
References: <51971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51971#issuecomment-447397297
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, let me spell out my usecase here a bit more clearly than I did in the PR description.

I am developing Haskell packages locally using Nix and Nixpkgs. Our team has one tool (let's call it `dsl-a`) that uses `megaparsec-6.5.0` for parsing and another tool (`dsl-b`) that uses `megaparsec-7.0.4`. Since `megaparsec` is an internal implementation detail of how the tools parse text into domain-specific types, it is not exposed in their public interfaces.

The problem comes up when we have packages that require both `dsl-a` and `dsl-b`. If we can only link against a single version of `megaparsec`, there is no way to depend on both simultaneously. If we *can* link against different transitive dependencies, the result works exactly as expected. Moreover, if something changes in the future—say `dsl-a` exposes a value directly from `megaparsec` and it's passed into a function from `dsl-b`—the failure case would be a compile-time type error from Haskell.

As it stands right now, we can't build tools that depend on both `dsl-a` and `dsl-b` using the standard Nixpkgs Haskell infrastructure *only because of the extra check this PR removes*.
