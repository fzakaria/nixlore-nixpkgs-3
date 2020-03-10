From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Node2nix: switch to community-maintained fork
Date: Tue, 10 Mar 2020 21:27:00 +0000
Message-ID: <82228.c597326112@nixpkgs.nixlore.dev>
In-Reply-To: <82228@nixpkgs.nixlore.dev>
References: <82228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82228#issuecomment-597326112
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any strong objections. 

What I basically care about is that I want node2nix to offer a high degree of compatibility and be based around as many "solid principles" as possible to ensure that we can derive and automate as much as possible without too many ad-hoc patches/workarounds and hacks.

I still remember when I was contributing to npm2nix years ago, is that I sort of lost how the whole thing worked and the only thing I did was adding patch layers on top of it so that I could get my use-case supported. With node2nix I'm basically trying to prevent that from happening.

Opening it up to other people and thinking about a better way to organize and coordinate changes in the future is definetely something that I consider a good thing. How that should be done should probably be discussed in a future thread.

Another question to all the folks here: are there any other changes in the fork that I missed? Not that I will blindly accept them, but I can at least look at them and see how we can get the underlying requirement implemented/covered.

Also slightly off-topic: I have some future plans on the drawing board to improve certain aspects, but they take a bit of time to materialize. For example, `node-env.nix` has evolved into a unmaintainable beast that is way too complicated than it should be. I already have some ideas how we can make the implementation a lot simpler and better customizable.

And another I'm considering is extracting certain pieces from node2nix into separate modules so that this functionality can be used independently. The advantage of doing this is that we can, for example, reuse certain concepts in other JavaScript deployment solutions, e.g. yarn integration, or to use them independently.
