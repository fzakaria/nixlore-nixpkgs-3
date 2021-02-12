From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Fri, 12 Feb 2021 11:11:46 +0000
Message-ID: <87903.c778132629@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-778132629
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. Packages tend to only work with one specific version of their dependencies.

Ok, that makes listing the dependency easy. We need only one version.

>     2. There is a lag between e.g. standard-library updating and things that depend on standard-library updating. This is unavoidable.

Yes. With my scenario 1. this means that we would need to wait until the reverse dependencies of standard-library have updated, or mark them as broken.

>     3. When Agda updates, everything will break

You mean, potentially? Often Agda libraries will still compile with a newer Agda.

>     4. I do not know of a single package with multiple dependencies, so have not considered dependency triangles or anything. Ideally the library maintainer would have found versions of libraries that work together.

Good point. I somehow thought there is a reverse dependency on agda-categories somewhere, but at least there is none in nixpkgs.

> 1 and 2 could be fixed by maintaining multiple versions of packages in nixpkgs. As far as I can tell (3) is unavoidable as Agda is tied into the haskell ecosystem.

We can still have older versions of Agda around. But it becomes a burden to maintain them all.

> Also I'm not really trying to push any method of doing things, I've just had a mess around and found that the data above is the necessary information you need (at least if you are maintaining multiple versions of packages)

Ah ok. I was just pointing out that we can either choose to maintain multiple versions, or stick with a single version. While multiple versions are nice, single versions are probably easier. But I'll support either decision.
