From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: compiling with ghcjsHEAD produces huge amount of files.
Date: Tue, 09 May 2017 23:20:49 +0000
Message-ID: <25595.c300329055@nixpkgs.nixlore.dev>
In-Reply-To: <25595@nixpkgs.nixlore.dev>
References: <25595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25595#issuecomment-300329055
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 4b77d42 I switched to using `symlinkJoin`, which results in less sharing than `buildEnv` (the former creates a new directory at every branch, whereas the latter attempts to symlink branches to the corresponding target directory). The switch was made because - resource utilization aside - it simplifies things greatly: if you want to manipulate the resulting symlink forest in some way, you can trivially do so as you have a bunch of writable directories nested under each other, instead of having to deal with symlinks pointing at read-only directories in the store, which would require a case-by-case conversion of sub trees into directories where/when you want to modify the contents.

Unfortunately, I didn't anticipate the resource growth issues (inodes, in this case). More concerning, though (IMO), is the fact that we have so many `/nix/store/*-ghcjs-*-with-packages`. @pbogdan, would it be possible to see the nix expression you're using to build your packages (dunno if there's anything private in there)?

An idea, while it's on my mind:

Instead of leaning on `symlinkJoin`, we might want to try to just make `buildEnv` easier to work with. If we had a function (in scope from `buildEnv` or perhaps `stdenv`) that would ensure that a given branch of the symlink forest was a writable directory, that would resolve most of the pain.
