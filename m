From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we avoid issue & PR rot? (was: [Nix-dev] Too many open issues)
Date: Mon, 01 Aug 2016 08:11:00 +0000
Message-ID: <17407.c236516015@nixpkgs.nixlore.dev>
In-Reply-To: <17407@nixpkgs.nixlore.dev>
References: <17407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17407#issuecomment-236516015
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c of course there are exceptions i.e. upgrading glibc which is a big clumsy patche and needs to be assessed carefully but you don't upgrade glibc any other day.

The problem with `glibc` updates is that you can upgrade it with a nice
small patch, and many things will still work. Some will randomly break,
though.

There are many libraries and tools with a similar problem but with 
a smaller area of impact.

> @7c6f434c :
> 
> > There will be a shortage of maintainers anyway, as I have advised some people to ask for maintainer rights and they refused to; I have no reason to expect this will diminish.
> 
> C4 will allow you to promote people to become maintainers therefore removing the barrier of asking and risking the humiliation by getting publicly turned down. 

Erm. You do not need to ask publically, and the people who I have asked
to apply for maintainership were always quite a bit above of the cutoff
for granting maintainership. Which could be easily verified by the 
recent history of such requests (I did mention that).

You cannot give someone maintainership without the person accepting it…

> > In general. I think C4 implicitly assumes a project with a build/test time under an hour.
> 
> CI is an important part of C4 as it allows us to identify wrong patches. There are two ways to deal with correct patches that wont pass CI. First ask contributer to fix. Second if contributer does not respond revert which is like two clicks with github. Out of experience I can say that the second option hardly ever occurs. 

There is also no correct notion of «correct» patch in NixPkgs: a library
upgrade can fix one things and break other ones and this often a value
tradeoff. Keeping both versions sometimes causes other problems.

> In terms of build/test time, sure the faster the better but if it takes longer than an hour it shouldn't be a problem it will however delay your responsiveness. But that is probably no different right now.

As far as I understand, right there are not enough resources to build
all the PRs with the rate they come in without judgement-based 
aggregation (even if we consider only the throughput).
