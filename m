From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Sun, 28 Apr 2024 10:31:21 +0000
Message-ID: <8567.c2081427074@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-2081427074
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It can't just be a collection of loose object files, as that takes too much space on disk. We have to use Git pack files.

I don't see that as a given. Sure it'd be space inefficient but that's a helluvalot better than not working at all.

> We shouldn't use Git itself to create the new repository, as we don't control its determinism, and its implementation is subject to change.

We don't have an exclusive right to determinism. As long as a tool explicitly guarantees determinism in its output, we can use it for FODs. See i.e. cargo or Go vendor hashes.

The problem is rather that git does have any such guarantees w.r.t. its repository format AFAIK. If that existed and was enforced by upstream (i.e. breaking it would be considered a bug) we could absolutely use it.

> This looks like the only sustainable solution: TRUSTING git and delegating to git some of nix' work.

> All other solutions are conceptually flawed and hackish because git and nix do more or less the same job so they will always keep stepping on each other's toes.

Git and Nix do not do the same job. Nix is primarily a raw *input-addressed* store for binary data while git is a *content-addressed* store for plain-text data.

The only overlap is that Nix also contains a content-addressed store on the side in the form of FODs aswell as the experimental CA-derivations.

I too would like to see native support for Git and other trustworthy content-addressing schemes such as IPFS or torrents. That's quite complex however as it'd necessitate changes to Nix itself and isn't really a topic to be discussed here. You'd need an RFC concerning the Nix package manager for that and quite a bit of lead-up time before it could actually be used in Nixpkgs probably.

> With the infamous autotools finally dying, the number of projects that fail to build when .git is missing will only go up and up.

Autotools has been dying for a while now. While I too whish it'd go on with it finally, that's still at least a few decades off.

Fortunately however, most build tools have no direct dependence on Git in any way. The worst they usually do is to encode the current commit id and that's where I'd draw the line for "the build tool is borken" too because any more dependency on the state of the VCS is a bug IMHO.

> From the perspective of a maintainer who has never heard about nix or similar (= most maintainers), abandoning tarballs simplifies the source release process greatly which (the irony) helps ensuring build reproducibility. Dropping the tarball layer of indirection also reduces the attack surface: see for instance the recent jiaT75 attack on XZ.

Note that this is an entirely tangential topic.

You also appear to be a little confused here. We have no hard dependence on upstream tarballs. We have fetchgit, fetchFromGitHub and the like and they're used everywhere. The only reason release tarballs are used in Nixpkgs is because of technical feasibility reasons (i.e. bootstrap) or because people had a preference for them. There is no clear policy concerning this, see https://discourse.nixos.org/t/reconsider-reusing-upstream-tarballs/42524.

This discussion only concerns calling fetchGit with the `leaveDotGit = true` argument which is necessary because in some rare cases, the build tool is (IMHO) broken and does have a hard dependency on the VCS state; it must be present during the (pure) build.

> As per my comment above - only when it is created by Git itself, surely?

Only when it's not guaranteed to be stable IMO. It doesn't matter whether git or some other tool generates it but it has to be stable. If some external tool's output is also not stable, that's no good either.
