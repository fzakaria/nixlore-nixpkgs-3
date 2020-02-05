From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 05 Feb 2020 02:35:38 +0000
Message-ID: <43795.c582213348@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-582213348
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's time for another update:

* I've **upstreamed all important changes from my `nixpkgs` fork**, so that static-haskell-nix is currently based on upstream `nixpkgs` ~master~ `unstable` [again](https://github.com/nh2/static-haskell-nix/pull/78).
  * This was made possible by the CI server, which has done [over 100 scheduled nightly builds](https://buildkite.com/nh2/static-haskell-nix/builds?branch=master) against nixpkgs `unstable` by now and allowed me to track down regressions such as [PyOpenSSL test failures](https://github.com/nh2/static-haskell-nix/pull/76) and [kerberos in openssh](https://github.com/nh2/static-haskell-nix/pull/69).
  * The version of `unstable` used in the builds [is now printed to the logs](https://github.com/nh2/static-haskell-nix/pull/77) (thanks @cdepillabout) for easier reproducibility.
* I fixed a very [nasty bug](https://github.com/nh2/static-haskell-nix/pull/74) that made it impossible to override the `haskellPackages` returned by static-haskell-nix further.
* I made progress on the long-term goal to build **static Haskell GUI apps**:
  * I found that upstream gtk lost its ability to build `.a` files with their switch to meson ([issue I filed](https://gitlab.gnome.org/GNOME/gtk/issues/2248)).
  * I fixed it upstram with PRs to both [`gtk4`](https://gitlab.gnome.org/GNOME/gtk/merge_requests/1172) and [`gtk3`](https://gitlab.gnome.org/GNOME/gtk/merge_requests/1196).
  * I managed to build a fully static GTK GUI demo program in C with nix.
  * This work is in progress on a branch. I want to extend it in the future to be able to build GTK Haskell apps.
* I worked a lot on building static Rust apps as a side project (using my existing static-haskell-nix static overrides), but that proves quite difficult and more in-depth work will have to be done on that.

Answering questions:

> So, what's left befor moving static-haskell-nix on top of nixpkgs?

Just the time and the infrastructure:

How should I make it so that, when static-haskell-nix's code is in nixpkgs, and somebody makes a PR against it, my CI server tests that change?

With it being in its own repo that's easy, it just happens for every PR to it, but how should it be done for nixpkgs PRs so that the server knows which PRs to build and test (ideally only after committer approval like with ofborg)?
