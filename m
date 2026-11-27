From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: Add resumable flag
Date: Fri, 27 Nov 2026 09:10:37 +0000
Message-ID: <589505.c7214369010@nixpkgs.nixlore.dev>
In-Reply-To: <589505@nixpkgs.nixlore.dev>
References: <589505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589505#issuecomment-7214369010
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127091037.jAeNwUhW7JqRxuoQlf1XcLP9PEuVgtt1pDqhKIaJr90@z>

> So about the checkboxes up top. Should I just leave the ones that are not relevant unchecked or check them?

Most people leave them unchecked. If it's not reasonably obvious why you've left something unchecked, I like to add a note (in italic after the existing text and/or in a sub-bullet) explaining why, but that's not at all required.

The aim of the checkboxes, at least as they're used here, is for people to see what you've done and therefore whether there are things they should be particularly thinking about, not as a comprehensive list of what needs to be done.

> And what do I do about e.g. the linux-aarch64 checkbox? I don't have such a system. I also don't believe, that the changes are different across different systems.

That's absolutely fine, and is one of the most common reasons for leaving checkboxes unchecked. If I'm reviewing a PR and I think it's particularly likely to affect a particular platform, or there's particular risk to a particular platform, seeing that the PR author hasn't been able to test it is useful for me to know what I should be thinking about.

> Also is there a way to run all nixos tests with one command? The documentation about that is a little meh.

In theory, `nix-build -A nixosTests <path-to-nixpkgs-checkout>`.

In practice, it's not documented because it's not something you want to do or something that is ever likely to work without a significant amount of care. There are a lot of tests, including plenty that spin up several virtual machines and do some fairly chunky work, so trying to run them all is a pretty big endeavour.

I'd only expect to see someone running specific NixOS tests that are related to their PR, e.g. if you were updating the Syncthing NixOS module, it'd be good to run the Syncthing NixOS tests. But even then it's not a requirement. If I were reviewing a Syncthing PR that hadn't run the tests, I wouldn't merge it myself until I'd run them myself, and that might mean it'd take longer to get merged, but I'd still be willing to merge it.
