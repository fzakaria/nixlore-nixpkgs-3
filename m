From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Expose nixos-tools (nixos-{generate-config, install, option, rebuild}) into nixpkgs
Date: Tue, 09 Aug 2016 18:50:30 +0000
Message-ID: <17616.c238653041@nixpkgs.nixlore.dev>
In-Reply-To: <17616@nixpkgs.nixlore.dev>
References: <17616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17616#issuecomment-238653041
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra,

> That will cause nix-env -qa to evaluate a NixOS system configuration, which probably adds some significant overhead.

Isn't lazyness going to save us here? `time` shows a slowdown of only 0.005s in the few tests that I've performed. (And 0.12s on `nix-env -qaP`).

> Another issue is that the nixos-\* tools were not written with the intent to be portable to other Linux distributions. I don't really look forward to having to support arbitrary other systems.

I was going to have a go at making it work on Ubuntu as a next step. I don't think anybody expects full-on support but I think by putting in full `/nix/store` paths for most binaries we can be fairly distro agnostic like the rest of `<nixpkgs>` no?

> If the goal is to support installing from inside another distribution, a better approach might be to use the system tarball

Yes didn't know about this, seems nice. I guess the power of nix means there's often many ways to skin a cat :-)

Given the negligible performance impact and the fact that these changes are relatively trivial, can I merge this?
