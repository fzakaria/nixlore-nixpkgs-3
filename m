From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update simgrid 3.19.1 -> 3.20 + parallel tests + enable darwin
Date: Thu, 02 Aug 2018 08:23:22 +0000
Message-ID: <42721.c409847165@nixpkgs.nixlore.dev>
In-Reply-To: <42721@nixpkgs.nixlore.dev>
References: <42721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42721#issuecomment-409847165
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @matthewbauer for the review. 

I agree that it seems odd to set this here, but I'm trying to parallelize the tests (and not the build) with``ctest``, which is not used by default by the checkPhase even if cmake is setup.

So, because the use of ``ctest`` is already a custom behavior,  I don't see any generic way to do that, and even if we can do it, I don't think that testing in parallel is really wanted for most of the project.

Also, it should not be switch on by the ``enableParallelBuilding`` variable, but by something like ``enableParallelChecking``, but still I don't see where we can set this variable.
