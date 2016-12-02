From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common update script (do not merge, PR opened for comments)
Date: Fri, 02 Dec 2016 08:53:39 +0000
Message-ID: <20844.c264404420@nixpkgs.nixlore.dev>
In-Reply-To: <20844@nixpkgs.nixlore.dev>
References: <20844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20844#issuecomment-264404420
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about turning the update scripts into own derivations with own files, they could be a separate nix file, be called as a package and have the executable outputting the current data as version

i wonder if there is way to evaluate actual nix paths without putting them into store (so the target/source file can be given as a file

in addition it makes sense to be able to have update scripts as general packages
think of the dozens of packages coming from a apt repository for example (steam + deps, enpass).

also for example python/lua/ruby packages and others do share a very common way to obtain update metadata
it would be really nice to be able to just drop in a generic helpers to most of those and be done with it
