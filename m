From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotNET packages
Date: Wed, 03 Jun 2015 13:26:11 +0000
Message-ID: <7955.c108409318@nixpkgs.nixlore.dev>
In-Reply-To: <7955@nixpkgs.nixlore.dev>
References: <7955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7955#issuecomment-108409318
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok this seems ready to me. Thanks for all the hard work!

cc @edolstra @vbgl @7c6f434c @offlinehacker  @thoughtpolice . I'd merge this in a few days to let you review this work if you are interested.

Some highlights:
- this PR adds a dotnetPackages
- it uses pkgconfig to resolve dll dependencies. This makes it possible to both build packages from source, but also use nuget to retrieve binaries in case there's no source code available.
- works also for fsharp packages
- it requires some special attributes handled via nix arrays, without passing through derivation env variables. After much thought we decided that was the best choice for now to avoid shell escaping hell.

Possible limitation, hopefully this is not a big problem, but we'll see in the future with more experience: pkgconfig files have the dll name without the .Net framework version. That means we ship dlls only for the latest framework version for each package.

As of .Net documentation, one can mix libs compiled for e.g. 3.5 and 4.0, as long as the .Net runtime is at least 4.0, because the runtime is backwards compatible.
