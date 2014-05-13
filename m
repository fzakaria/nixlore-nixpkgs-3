From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide `buildGoPackage` function with $GOPATH setuphook
Date: Tue, 13 May 2014 23:39:25 +0000
Message-ID: <1131.c43026622@nixpkgs.nixlore.dev>
In-Reply-To: <1131@nixpkgs.nixlore.dev>
References: <1131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1131#issuecomment-43026622
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first one (buildGoPackage (fetchgit { ... })) means that buildGoPackage can never be extended with other function arguments.

Good point.

> Do Go packages always come from GitHub?

The Go compiler has hard-coded support for Bitbucket, GitHub, Google Code and Launchpad, with the expected url formats documented under ["Remote import paths"](http://golang.org/cmd/go/#hdr-Remote_import_paths).

As a side rant, the Go community's lack of discipline around versioning is rather annoying (with the Go compiler reinforcing the "just pull from master" attitude, as it doesn't allow for specifying revisions/tags). I have a plan for a "go2nix" tool that, given a release date, will traverse the import graph looking for revisions of each dependency as close to the release date as possible, ultimately generating a nix expression. I feel almost dirty suggesting such a thing, but it seems like the most practical approach to Go package automation, given the lack versioned releases...

> BTW, note that we now have a fetchFromGitHub function, which is preferable over fetchgit because it doesn't pull in Git as a dependency and is probably faster.

Yes, I was very happy to see that commit the other day - very nice :).

I'll hack on this a bit and see what you think.
