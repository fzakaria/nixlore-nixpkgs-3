From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Tue, 20 Mar 2018 00:42:35 +0000
Message-ID: <37369.c374433631@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-374433631
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar

> As @dezgeg said, unfortunately this is a problem for non-free drivers.

Why? `nixGL`-style wrapper can wrap any version of the driver, including exactly the same version as used by the distro.

> It's too hacky as is though, better to fix this in the drivers.

I agree, but making someone's machine to boot into tty instead of X would be unfortunate. I'll check all the drivers I can with this branch later this week.

> I don't think we can make binaries output a warning prompting for `nixGL`

We can't. But we can make `nix-env` to print a warning when installing and updating packages and we can make a version of `buildEnv` that wraps all binaries.

A simple idea how that can be done without patching `nix`: just `trace` warnings in stdenv's `mkDerivation` when evaluating without `config.binariesWillRunInNixOSLikeEnvironment` (or `config.IKnowIShouldUseTheWrapper`, or whatever) option (and set that option in NixOS by default). (And I wanted to implement such warnings for https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370241125 anyway).

> order of preference

If things never work without you doing the proper thing (the wrapper) then (if you didn't already see the warning described above) you would simply look up the "no libGL" error message and find #9415/the documentation. Meanwhile, with the FHS hacks in place errors are going to be wildly different depending on the user's config/installed libraries.

@dezgeg

> ... Nixpkgs x.y app loading a NixOS (x+1).z OpenGL driver. Or a proprietary game depending on a vendored dynamically linked libstdc++ on a NixOS OpenGL driver, for that matter

Hm, right. I guess, strictly speaking, anything installed outside of `systemPackages` can have the same problem on a given booted system. Including `nix-env -i`-installed packages from a different revision of nixpkgs.

But, if `libstdc++`s (or any other library for that matter) disagrees with another version of itself we can't really do anything without libcapsule. And even with libcapsule stuff can break (think two versions libstdc++ doing their own buffering on the same file descriptor), just with a smaller probability.

@abbradar, @descriptor

Personally, I would be ok with leaving the hacks in (I don't run nix things on non-NixOS, nor do I run any unfree software except for the drivers), but it still seems wise to me to push as much of responsibility for consistency into nixpkgs and make all inconsistent use cases to fail with a deterministic error message when possible.

I would even go as far as to replace the `driverLink` thing with a env variable NixOS would set by default. This way NixOS would use the same code path as non-NixOS with `nixGL`-style wrapper and non-NixOS problems like #9415 would simply be impossible. This also would alleviate

> Nixpkgs x.y app loading a NixOS (x+1).z OpenGL driver

somewhat by allowing you to use different `nixGL`-style wrappers for NixOS itself.
