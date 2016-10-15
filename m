From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchdata and fetchmulti
Date: Sat, 15 Oct 2016 14:45:53 +0000
Message-ID: <19540.c253988490@nixpkgs.nixlore.dev>
In-Reply-To: <19540@nixpkgs.nixlore.dev>
References: <19540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19540#issuecomment-253988490
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews! I realize my vision isn't complete here and it's more of a 20% review.

The problem I am trying to solve is that it takes a lot of time to update packages. Most of the time it's enough to bump the version and update the sha256 but right now it's hard to automate that because the data is mixed with the mkDerivation bits. First bump the version, then run `nix-prefetch-url` and copy-and-paste the sha256 back into the file. My thinking is that if that data would be externalized then it would make things easier to automate.

Right now all I am doing in this PR is to move all the data into a pure nix (NIXON) declaration (which explain why fetcher is also a string) with the idea that in a further PRs I will be able to move that out to a separate file. I also converted a couple of files to `fetchOneOf` to demonstrate how it would work but there are a lot left to do.

I want us to get into a situation where the source data can live in a separate file (eg: `fetchdata import ./source.nix`) and have a tool that's able to update that external file either automatically by finding the list of upstream releases or manually with the user giving the version that he wants. If we have that we can also notify the maintainers of new releases and get a better sense of which parts of nixpkgs need more work.

If we can agree on the `fetcher` as a key and that interface in general I am happy to just propose the `fetchOneOf` fetcher in this PR and wait for the more complete picture to form before introducing the `fetchdata` function into nixpkgs.

What do you think?
