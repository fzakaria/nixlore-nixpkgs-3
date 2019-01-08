From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [linux-hardened] RANDSTRUCT can't be enabled, issues with out of tree modules
Date: Tue, 08 Jan 2019 00:03:25 +0000
Message-ID: <53592.c452126545@nixpkgs.nixlore.dev>
In-Reply-To: <53592@nixpkgs.nixlore.dev>
References: <53592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53592#issuecomment-452126545
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So as it turns out this is "by design": see the last few paragraphs in https://lwn.net/Articles/722293/

If we want to ship RANDSTRUCT in nixpkgs, we'll need to have a fixed seed for all nixpkgs users, which reduces the usefulness of RANDSTRUCT (it doesn't make it useless, since it still increases diversity and thus makes exploits harder to develop).

NixOS could however allow users to define their own seed -- at the cost of not being able to use binary caches for kernel / module packages. It's not perfect -- if build machine == deployment machine the seed will be trivially readable in the Nix store, but the kernel itself is readable in the Nix store and I'm pretty sure from there one can recover the seed anyway. This still forces attackers to specifically target NixOS-hardened setups, which I imagine is a population below the caring threshold :-)

Plan:
1. Extend our kernel / module builds to be able to inject a RANDSTRUCT seed.
2. Define a fixed default seed for NixOS.
3. Add a NixOS option to override the seed, with proper documentation as to the security and usability tradeoffs (no shared binary caching, 

Not completely sure how to implement this just yet, just throwing it out here for potential feedback.
