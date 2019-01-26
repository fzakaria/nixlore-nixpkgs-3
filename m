From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-specific overrides in bazel 0.21 broke java compilation
Date: Sat, 26 Jan 2019 20:46:49 +0000
Message-ID: <54289.c457864691@nixpkgs.nixlore.dev>
In-Reply-To: <54289@nixpkgs.nixlore.dev>
References: <54289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54289#issuecomment-457864691
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing override just works (what was the original problem why it was introduced?)

It cannot work, because there is no network in sandboxed nix builds. I’ll try it out with your proposal.

We should also add a simple compilation test for Java, as we did with python.
