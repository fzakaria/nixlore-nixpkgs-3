From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goPackages: make it easier to automate updates
Date: Thu, 10 Mar 2016 20:43:56 +0000
Message-ID: <13819.c195038155@nixpkgs.nixlore.dev>
In-Reply-To: <13819@nixpkgs.nixlore.dev>
References: <13819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13819#issuecomment-195038155
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm edging towards just writing my own personal tool to update `go-packages.nix` in place. I'll have to modify [`hnix`](https://github.com/jwiegley/hnix) to support source locations, and then I'll have to write a pretty printer that preserves unmodified source locations, and calculate the diffs between source locations, and partially evaluate the parsed expressions so I can resolve things like string interpolations when I analyze existing package definitions...

But it would work. And it would get us out of the predicament that we're currently in; if you look at `go-packages.nix`, it's seen very few updates over the past 6-12 months. For the very few packages that do push git tags for releases, we're behind by _many_ major revisions (`consul`, `serf`, `vault`, etc), and the other packages are 6-12 months behind master.

Either way, I need to get unblocked. I need to use a bunch of Hashicorp's stuff for some upcoming projects, and I don't want to put in 10 hours updating it all if I'm just going to put in another 10 hours every two to four weeks. And, ideally, everyone gets to benefit from whatever I do. Nothing is more crushing than knowing someone else has put in the hours to do something _after_ you've gone through the exact same steps, and you realize that -- had they contributed their work -- you could have spent an hour or two with friends, instead of doing boring, uninspiring, monotonous grunt work in front of a computer screen.
