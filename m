From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Mon, 26 Sep 2016 13:26:33 +0000
Message-ID: <18934.c249568778@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249568778
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think including _just_ the packages needed for all packages with native deps is less work in the end, so we might as well keep all of melpa-stable (or other repos).

@the-kenny We can't keep just MELPA Stable because it has dependencies on MELPA. :weary: At that point, we might as well keep everything.

> My suggestion is: Simplify emacs2nix and teach it (to some degree) about native dependencies. A simple json file with a mapping of package-name -> [nix-attr-path, ...] should suffice here.

I'm not sure what you mean by "simplify emacs2nix". Handling native dependencies would be a significant and unnecessary complication. Native dependencies of generated packages can be handled by an override on the Nix side.

> Another improvement would be to emit compacted JSON for the generated emacs package set. This would minimize the differences in each commit.

This would significantly _increase_ the commit size. Right now, updating a package only changes the version number, the Git revision (or Mercurial, Bazaar, etc.), and the source hash. The diffs for individual packages are quite small and are actually intelligible to a human. The only reason the update commits are as large as they are is because we're updating thousands of packages at once.

> What's the performance on JSON in nix? It's quite easy to emit it from practically any language, and I think it's a good way of storing hashes/urls/names for many packages (emacs, chicken, haskell(?)). This would simplify tooling as the tools wouldn't have to emit nix expressions directly. Plus such JSON can be diffed easily and possibly even shared with guix.

The performance of Nix's JSON parser is absolutely terrible. I originally did JSON with emacs2nix. Not only is the parser's performance bad, but after Nix parses the JSON, you have to turn it into packages on the Nix side. That involves some actual computation, mostly string handling. Anything in Nix that isn't strictly declarative is impossibly slow.

Also, Nix's JSON parser only supports a _subset_ of JSON. Which subset? Your guess is as good as mine. At least, I know it doesn't support Unicode strings. That alone probably isn't a deal-breaker, unless you happen to be using a JSON-generating library in your language of choice which assumes full JSON compliance.
