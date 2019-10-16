From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wine series3
Date: Wed, 16 Oct 2019 07:26:47 +0000
Message-ID: <71216.c542562709@nixpkgs.nixlore.dev>
In-Reply-To: <71216@nixpkgs.nixlore.dev>
References: <71216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71216#issuecomment-542562709
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > wine4 built with nix doesn't properly work on macOS.
> 
> Is there an issue somewhere describing the problems? Here on our tracker and upstream?

fdd6937 is really just a missing dependency that nix doesn't provide.
6a0af92 contains some commentary about the result of the linked binary.

even though I was able to build wine4 on macOS Mojave with homebrew; it had the same runtime issues I've experienced with the wine4 built produced by nixpkgs. Those runtime issues mostly concern the execution of the `remote-iserv.exe` utility I use to cross compile haskell code to windows. The runtime crashes do not happen with wine3. I was not able to nail the exact issue down that causes the runtime crashes of wine. Hence with only a vague "doesn't work", no issues were filed. This is also why I just want to have "series3" available as an additional set of sources; for when stable/unstable just don't work. Sadly we can't override the wine sources through an overlay; that would have been my first choice.
