From: "sappo" <sappo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we avoid issue & PR rot? (was: [Nix-dev] Too many open issues)
Date: Mon, 01 Aug 2016 06:42:08 +0000
Message-ID: <17407.c236501260@nixpkgs.nixlore.dev>
In-Reply-To: <17407@nixpkgs.nixlore.dev>
References: <17407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17407#issuecomment-236501260
X-GitHub-Login: sappo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey Guys, 
I'm one of the maintainers of zeromq and I have been using C4 with great success since almost 3 years. Here are some comments that did come to my mind.

@Profpatsch:

> This also means we need a second process for ensuring code and functionality correctness for releases.

First I'd like to say that C4 those not create any kind of overhead or a new process indeed it's self-governing and will eliminate those processes.

@obadz:

> @sjmackenzie still the assumption here is that there is no shortage of maintainer time to assess correctness and merge all those PRs.

C4 ensures that each patch defines one clear and agreed problem, and one clear, minimal, plausible solution. So commits are usually rather minimal in term of changes. This also means that a PR can consist of a couple or more commits. If someone comes with a big clumsy patch though we will deny it as it is not possible to asses correctness or rather we will ask him nicely to follow C4.

@7c6f434c of course there are exceptions i.e. upgrading glibc which is a big clumsy patche and needs to be assessed carefully but you don't upgrade glibc any other day.

@7c6f434c :

> There will be a shortage of maintainers anyway, as I have advised some people to ask for maintainer rights and they refused to; I have no reason to expect this will diminish.

C4 will allow you to promote people to become maintainers therefore removing the barrier of asking and risking the humiliation by getting publicly turned down. In fact that's the reason why I did become a maintainer in the first place. Of course most people you promote wont become full time maintainers. They will perhaps only comment and merge PRs they care about or vanish for a couple of month before doing any maintaining activities. But still in general you will end up with more maintainers. Those maintainers you promote and who'll never become active you can safely remove after some time. Though we never have done this.

@7c6f434c:

> In general. I think C4 implicitly assumes a project with a build/test time under an hour.

CI is an important part of C4 as it allows us to identify wrong patches. There are two ways to deal with correct patches that wont pass CI. First ask contributer to fix. Second if contributer does not respond revert which is like two clicks with github. Out of experience I can say that the second option hardly ever occurs. 

In terms of build/test time, sure the faster the better but if it takes longer than an hour it shouldn't be a problem it will however delay your responsiveness. But that is probably no different right now.

Hopefully those comments are useful to you. I'm also happy to answer any further of your questions or concerns!

Cheers,
Kevin
