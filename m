From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common update script (do not merge, PR opened for comments)
Date: Fri, 02 Dec 2016 10:54:05 +0000
Message-ID: <20844.c264427948@nixpkgs.nixlore.dev>
In-Reply-To: <20844@nixpkgs.nixlore.dev>
References: <20844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20844#issuecomment-264427948
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>@RonnyPfannschmidt (general update script) I'm sure as we go we will have many common update scripts. example from my current code would be a script which ["looks for latest revision in a branch"](https://github.com/mozilla-releng/services/blob/master/nix/tools/default.nix#L10) but i'm sure we'll invent some more

I am more for reusable snippets, we already have some to break out in
`nixpkgs-monitor`, some other scripts, my `update-walker`…

>@7c6f434c (every updateScript needs to call pushd) I don't like this part either, ideally i would do this pushd/popd from an ``update.nix`` but I'm not sure it is possible to know the path of the expression. but i didn't look much into it. I would love to be proven wrong.

A separate attribute would already be an improvement.

Also we could try optionally instrumenting callPackage.

A change in Nix is also an option, but this would require some careful
design so that it doesn't allow leaking NixPkgs location into NixOS 
instance hash.
