From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add bisq
Date: Wed, 24 Mar 2021 08:14:18 +0000
Message-ID: <69807.c805597513@nixpkgs.nixlore.dev>
In-Reply-To: <69807@nixpkgs.nixlore.dev>
References: <69807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69807#issuecomment-805597513
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the package such that the end-user build is reproduceable, which should eliminate the _hash mismatch_ problem.

In a nutshell, the fixed-point "fake build" is now a separate Nix package only meant to be used by package maintainers. This new "package" called _mkdeps.nix_ does the "fake build" and produces a script, which when executed generates a fixed-point derivation for all of the Java dependencies; A file named _deps.nix_. The Bisq package uses _deps.nix_, effectively "pinning" the Java dependencies and making the Bisq package reproduceable.

Let's see how this works out.
