From: "marc-hb" <marc-hb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Sat, 27 Apr 2024 19:01:33 +0000
Message-ID: <8567.c2081152014@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-2081152014
X-GitHub-Login: marc-hb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It could be fun if nix derivations could accept a different checksumming method. Even if the folder checksum differs I trust git to always give me the same checked-out content. Having to provide both the git ref and the folder checksum feels redundant.

...

> 1. Compute the hash of the whole directory, excluding .git.
> 2. Get the checked-out commit (in git terms, that's what makes a repo "reproducible").
> 3. Combine both previous points to get the final hash.

> Obviously it's not 100% pure, but it would be OK for most projects that rely on the availability of the .git folder.

This looks like the only sustainable solution: TRUSTING git and delegating to git some of nix' work.

All other solutions are conceptually flawed and hackish  because git and nix do more or less the same job so they will always keep stepping on each other's toes.

With the infamous autotools finally dying, the number of projects that fail to build when .git is missing will only go up and up. From the perspective of a  maintainer who has never heard about nix or similar (= most maintainers), abandoning tarballs simplifies the source release process greatly which (the irony) helps ensuring build reproducibility. Dropping the tarball layer of indirection also reduces the attack surface: see for instance the recent jiaT75 attack on XZ.


> Excluding .git from the hash and "trusting" it to be deterministic for any (reasonable) interacton isn't a terrible idea IMO but would need to add complexity and special cases to Nix itself which I don't think we should do.

Yes this the price to pay: trusting git requires special cases in nix code and some "impurity". But it does not seem avoidable.

Checksumming .git/ seems futile. However it should be practical to checksum's git _outputs_ and use that instead: `git describe`, `git tag` etc. Git's user interface is obviously much more stable than its internals.
