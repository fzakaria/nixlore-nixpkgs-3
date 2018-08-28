From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] More conservative SCC tagging for Haskell libraries
Date: Tue, 28 Aug 2018 11:44:35 +0000
Message-ID: <45677.c416554089@nixpkgs.nixlore.dev>
In-Reply-To: <45677@nixpkgs.nixlore.dev>
References: <45677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45677#issuecomment-416554089
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti 

> are there any use-cases where people would actually want profiling for all-functions rather than exported-functions?

When you're working on a collection of packages people might want to profile with `all-functions` to investigate how the packages work together. However in that case people are likely in full control of those packages and will be able to override them with `profilingDetail="all-functions"`.

> I wonder because the authors of ghc and Cabal chose all-functions profiling as their default, and I have to assume there are reasons for that choice?

I think the reason is what I explained above. It's the proper default for profiling the package you're working on. Probably not for dependencies.

We could ask the GHC devs for advise if we're unsure.
