From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Sat, 07 Sep 2019 21:28:54 +0000
Message-ID: <68193.r285188521@nixpkgs.nixlore.dev>
In-Reply-To: <68193@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#pullrequestreview-285188521
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all thanks a lot for working on this! The current implementation of `nixos-option` is indeed rather fragile and should be replaced entirely IMHO.

However I'd like to express a few concerns about the current approach:

* When we work on `nixos-option` we should also take a refactoring of [`nixops show-option`](https://nixos.org/nixops/manual/#command-nixops-show-option) into account: this command [uses strict evaluation](https://github.com/NixOS/nixops/blob/b5b805215b5071bfe7a1e256e660d977faf329be/nixops/deployment.py#L320-L334) to introspect attributes of the current deployment which happens to cause evaluation failures in several cases and doesn't provide a human-friendly output e.g. when querying an attribute set. So I guess that it would make sense to build a solution that can be easily used with `nixops show-option`.

* Not sure if evaluating the entire system config every time is worth the overhead since it needs to be re-implemented by several other tools (e.g. I built a wrapper for `evalModules` in [`nix-zsh-completions`](https://github.com/spwhitt/nix-zsh-completions/blob/master/_nixos-option)). Some months ago I discussed that with @fpletz and @elseym and we had the idea that a config activation should dump the current config (including details about where a value was declared) as JSON in `/run/current-system`, in that case tools like `nixops show-option`, `nixos-option`, their autocompletions and any other arbitrary tool would simply need to parse the JSON. Unfortunately I lacked time to build a proper implementation for that, but mostly out of interest, what would you think of that? :)
