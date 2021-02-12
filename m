From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Fri, 12 Feb 2021 10:27:33 +0000
Message-ID: <87903.c778111900@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-778111900
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I'm not exactly sure what your points mean here but the things I have noticed are:
1. Packages tend to only work with one specific version of their dependencies.
2. There is a lag between e.g. standard-library updating and things that depend on standard-library updating. This is unavoidable.
3. When Agda updates, everything will break
4. I do not know of a single package with multiple dependencies, so have not considered dependency triangles or anything. Ideally the library maintainer would have found versions of libraries that work together.

1 and 2 could be fixed by maintaining multiple versions of packages in nixpkgs. As far as I can tell (3) is unavoidable as Agda is tied into the haskell ecosystem.

Also I'm not really trying to push any method of doing things, I've just had a mess around and found that the data above is the necessary information you need (at least if you are maintaining multiple versions of packages)
