From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document why versionedDerivation should not be used
Date: Sat, 15 Mar 2014 09:43:26 +0000
Message-ID: <1957.c37721702@nixpkgs.nixlore.dev>
In-Reply-To: <1957@nixpkgs.nixlore.dev>
References: <1957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1957#issuecomment-37721702
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, duplicating the change in all files that need it is the path maintainers have usually chosen in the path. I think everyone agrees that this is not an ideal solution. On the other hand, it's not a really bad solution either: it works okay'ish in practice. The effort involved in maintaining multiple versions does not come from the fact that there are multiple text files to edit. It comes from the fact that all those versions need to be built and tested! If I have a patch that I know applies to all versions of GHC, then making the necessary changes in all those nix files related to GHC takes a minute, maybe. Figuring out whether a patch really applies to all versions of GHC, on the other hand, may take several hours.

Personally, I maintain several packages that do come in multiple versions (boost and ghc, for instance). I've always thought that the redundancy in those files is aesthetically displeasing. I don't like the code duplication. At the same time, it has never been enough of a problem for me to be motivated actually fix it.

If I wanted to remedy the proliferation of Nix files in the ghc tree, though, I wouldn't want to use `versionedDerivation`. Rather, I'd make `src` an input to the build function.
