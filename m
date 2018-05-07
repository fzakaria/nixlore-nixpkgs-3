From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cleanup all-packages.nix
Date: Mon, 07 May 2018 19:07:46 +0000
Message-ID: <40047.c387170401@nixpkgs.nixlore.dev>
In-Reply-To: <40047@nixpkgs.nixlore.dev>
References: <40047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40047#issuecomment-387170401
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think in practice we do use versioned arguments a lot in Nixpkgs.

We do. But once in while people with commit access remember about this policy and make other people change perfectly good PRs.

> I still think the original policy is good

I disagree. I think package-related things should be stored in the package expressions themselves, not dispersed through the rest of nixpkgs. I think that the original policy is good only for packages that are actually generic over the dependency version. That is, I prefer to think of package arguments as having "types". Do `gtk2`, and `gtk3` have the same "type"? For some packages, maybe, but most packages will distinguish between them at build-time, hence they should be different arguments of different "types".

> The point is that we don't want new packages to use old dependencies & when they do it should be extremely obvious. ...

OfBorg checks evaluate all packages, hence the issue you describe is impossible.

> I prefer the former but also realize it would make all-packages.nix even bigger without any obvious benefit (besides maybe discoverability).

See above.
