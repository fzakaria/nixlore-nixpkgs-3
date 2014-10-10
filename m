From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: add support for recursive dependencies
Date: Fri, 10 Oct 2014 21:47:30 +0000
Message-ID: <4018.c58720685@nixpkgs.nixlore.dev>
In-Reply-To: <4018@nixpkgs.nixlore.dev>
References: <4018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4018#issuecomment-58720685
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried removing the peer dependency, but npm wanted to install it and
failed because of network of course.

On Fri, Oct 10, 2014 at 11:45 PM, Sander van der Burg <
notifications@github.com> wrote:

> @lethalman https://github.com/lethalman In the old npm2nix
> implementation, peer dependencies are considered dependencies that must be
> installed just like ordinary dependencies and development dependencies.
>
> However, after having some discussion about peer dependencies during the
> NixOS sprint, as well as doing some experiments, we have discovered that
> peer dependencies are not deployed by NPM, despite the fact that the
> package.json manual suggests it.
>
> Peer dependencies turn out to be a checking mechanism. So it basically
> checks whether there is no incompatible version used accidentally somewhere
> in the directory tree. That's all. Sometimes this could happen if a version
> range has been specified and an incompatible shared dependency is provided.
>
> In just tried the reengineered npm2nix branch (that lives inside my
> personal npm2nix fork) with these two packages, and they seem to deploy
> just fine. Peer dependencies are not installed. Furthermore, NPM does not
> barf either.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4018#issuecomment-58720517.

##

www.debian.org - The Universal Operating System
