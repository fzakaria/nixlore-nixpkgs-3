From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Mon, 26 Sep 2016 12:54:42 +0000
Message-ID: <18934.c249561311@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249561311
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing: We tend to have this or a similar discussion whenever we include automatically generated packages in nixpkgs.

Is there some kind of guideline, or at least some consent, on if/how we should include these? There are good cases for and against including them, and I think some standardized way of packaging/updating/committing/tooling would be very helpful. For example we could write us a bot that automatically runs a bash script every two days (or so) that runs tools for different languages to automatically update their libs. If all tests succeed the bot would automatically merge it. We could even do this (almost) completely on Hydra.

What's the performance on JSON in nix? It's quite easy to emit it from practically any language, and I think it's a good way of storing hashes/urls/names for _many_ packages (emacs, chicken, haskell(?)). This would simplify tooling as the tools wouldn't have to emit nix expressions directly. Plus such JSON can be diffed easily and possibly even shared with `guix`.
