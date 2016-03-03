From: "trane" <trane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make scala versions explicit
Date: Thu, 03 Mar 2016 16:56:45 +0000
Message-ID: <13622.c191857788@nixpkgs.nixlore.dev>
In-Reply-To: <13622@nixpkgs.nixlore.dev>
References: <13622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13622#issuecomment-191857788
X-GitHub-Login: trane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are all sorts of things that can change between releases that are unintended. Further, making explicit what dependencies and version of dependencies one has seems more inline with the nix philosophy.

What if I'm testing builds across multiple environments and some environments have the latest channel and others don't? Regardless of the outcome of the build (being successful or not), I am not testing the same thing everywhere -- to me, this violates one of the core assertions and benefits of running nix.

So, the motivation of this PR is to better align the Scala packages with that explicit, deterministic dependency and versioning that nix provides. Further, to maintain the status-quo (for those that don't want to use the benefits of explicit versioned packages) I've continued the ability to utilize the symlink-like `scalaX` packages.

When a new version of Scala is released the symlink-esque pointers can be updated and no one's code has to change. However, for those of us that want to have tighter guarantees about what version is being used across environments we can have that too!

I'm completely open to an alternative solution to the package versioning problem than multiple files (I stole this idea from the Haskell and Erlang folks). However, for many (including me) the status-quo is not in-line with making dependencies explicit and deterministic - which means I need to provide my own nix channels internally to work-around this problem.
