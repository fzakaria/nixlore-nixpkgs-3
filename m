From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: init at 0.29.0
Date: Sat, 24 Aug 2019 06:40:03 +0000
Message-ID: <63725.c524525893@nixpkgs.nixlore.dev>
In-Reply-To: <63725@nixpkgs.nixlore.dev>
References: <63725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63725#issuecomment-524525893
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Answering out of order, as that makes things a little easier to follow (for me at least).

>   But from what I "understand" from the formula after a first version of the
>   compiler got into nix the new ones are built after it. Having a new
>   lineage. Am I right?

No - the previous versions of "our" compiler are not used for building crystal - we use the binary distribution. If the latest binary we have is not able to, we will simply bump the binary to the latest and then use that.

>   That is how Crystal releases works. That is the rule that should
>   be followed since the compiler is bootstrapped.

Is it an issue that we don't do it that way?

>   Is there are stable change to be done once a new version is released?

It's always a balancing act between the number of packages we are interested in carrying and what the needs of the users are.

Basically, how I do it is this way:

- when stable is branched off from unstable (near a release of NixOS), this is the version that will stay for the lifetime of stable (6 months until the next stable).
- in unstable we have at minimum the latest version plus whatever version was in the last stable.

We don't backport new crystal versions to stable. Although it's trivial to do, backports are reserved for security fixes.
