From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Sun, 28 Oct 2018 00:54:04 +0000
Message-ID: <47684.c433667396@nixpkgs.nixlore.dev>
In-Reply-To: <47684@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#issuecomment-433667396
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just appending overlays won't suddenly make things more deterministic as the existing overlays are still in effect

The logic in this PR is entirely deterministic. If someone wants to have a fresh Nixpkgs, they should just import it. Having `pkgs.nixosTest` ignore `pkgs` defeats the purpose of putting it in `pkgs`.

> so I think we have to be really careful whether we really want something like this.

It makes sense for a project to use Nixpkgs as a central part of their Nix expressions. Having functions like `nixos` and `nixosTest` there makes it easy to create images and tests based on the project-specific `pkgs`. Setting this up used to require a deep dive into the Nixpkgs/NixOS directory tree, which is a waste and likely results in ad-hoc solutions that are worse than this.

> What would be the actual use cases where importing <nixpkgs/nixos/tests/make-test.nix> or <nixpkgs/nixos/lib/testing.nix> wouldn't work?

These don't work if you only have a `pkgs` attrset with custom stuff inside. With `master`, you have to go out of your way to insert it into the NixOS configs.
Another use case is where you have many machines that need to be evaluated. With `master`, if you use those imports, you will re-apply Nixpkgs for each machine, which will waste a lot of time producing the same `pkgs` over and over.
