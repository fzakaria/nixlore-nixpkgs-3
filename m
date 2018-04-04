From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Experimenting with submodules in nixpkgs
Date: Wed, 04 Apr 2018 19:01:01 +0000
Message-ID: <37527.c378709464@nixpkgs.nixlore.dev>
In-Reply-To: <37527@nixpkgs.nixlore.dev>
References: <37527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37527#issuecomment-378709464
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we would move not just the source but an expression in a submodule, we get the added benefit of being able to set up different permissions, although it also has a clear disadvantage: not being able to see all expressions directly.

Yes, I think that with regard to putting package expressions in the "same place" as package sources, submodules-in-nixpkgs has all the same issues as tarballs. Getting the package expression out of the submodule will have the same advantages and the same disadvantages as getting a package expression out of a tarball.

I think submodules might reduce the need to move package expressions to the "same place" as package sources, though. If the package source is a submodule of the nixpkgs repo, the package expressions and package source are already conceptually a lot "closer together", and maybe that obsoletes some of the reasons for putting expressions next to sources. (Sorry, super vague I know :))

On the other hand, Nix expressions in submodules could be really interesting for another use case: An overlay repo (or even an individual project) could put _Nixpkgs_ in a submodule, rather than doing pinning by other means. Or to reverse it: maybe you could modularize Nixpkgs into multiple overlays, pulled in as submodules, which themselves have submodules pointing to the source code for their packages. Of course, then you'd have nested submodules, which sounds like a nightmare, but maybe with sufficient tooling could actually be very cool.
