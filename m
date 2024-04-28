From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Sun, 28 Apr 2024 13:45:18 +0000
Message-ID: <8567.c2081489816@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-2081489816
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It can't just be a collection of loose object files, as that takes too much space on disk. We have to use Git pack files.
> 
> I don't see that as a given. Sure it'd be space inefficient but that's a helluvalot better than not working at all.

I understand that it was just too space inefficient (20x) to be considered: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-133393592

> Only when it's not guaranteed to be stable IMO. It doesn't matter whether git or some other tool generates it but it has to be stable. If some external tool's output is also not stable, that's no good either.

As I understand, the reason for why we are where we are now is because 1) Git indeed has not made any promises about deterministically creating repositories, even when sticking to a single Git version; 2) future versions of Git may change the repository creation code, e.g. by switching to a new pack file format.

> We don't have an exclusive right to determinism. As long as a tool explicitly guarantees determinism in its output, we can use it for FODs. See i.e. cargo or Go vendor hashes.
> 
> The problem is rather that git does have any such guarantees w.r.t. its repository format AFAIK. If that existed and was enforced by upstream (i.e. breaking it would be considered a bug) we could absolutely use it.

Right. But, are there any existing tools that create Git repositories and do have a stated commitment towards determinism?

If not, why not create our own?
