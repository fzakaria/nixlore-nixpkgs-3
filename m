From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Tue, 26 Sep 2017 20:24:35 +0000
Message-ID: <9682.c332324361@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332324361
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vyp It sounds like we are on the same page regarding package names.

> Unless I'm missing something, he could though, he just didn't know about pinning.

If I understand correctly, pinning allows a `.nix` to specify what *channel* it gets, not what *dependency versions* it gets. Package versions are still just whatever the channel provides. That may solve the "reproducible" issue, but not the "specific dependency version".

If you are dependent on the channel for reproducible builds, what happens when the channel updates a package?

Channels are effectively nix versions. Using the `17.09` channel is akin to using `Debian 9`, and using the `master` channel is akin to using `Debian sid/unstable`. Neither guarantees a specific package version *unless* you specify a specific *channel revision*. If I understand correctly, that is what you mean by "pinning". There are several obvious issues with that:
1. What's "pinning"? Is this ever explained to a new user? Where?
    * (Yes, *I* understand what it is now, but new users probably will not, meaning it doesn't exist to them.)
1. Your packages *never* get bug-fix updates
1. Your packages *never* get security updates
1. Broken package expressions *never* get fixed.
1. If you need to update *one* package, you *must update them all*.
    * This can be seen as either consistency, or limitation. It depends on the use case.

> I think the bigger issue with that though is that I don't really think 'channels' are all that useful for development environments. They're probably OK for users, but you're right channels are too limiting because you're always stuck on what's on your channel.

That's the heart of the issue. The problem is not the limitation of channels, *per se*, but the fact that we are trying to shove them into a use-case they aren't designed for.

Like I said earlier, channels are like OS versions.
* They provide the latest version of a package that they want to provide.
* They may provide multiple versions of a package, to fill dependencies.
    * This introduces a naming conflict that we are *working around* instead of fixing.
* They *do not* provide older package versions that aren't used by other packages.
    * That's reasonable, since users don't want them, but developers do.
    * How about we give developers a clear way to do that?
        * I don't think channels are the solution here.
