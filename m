From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Wed, 09 Aug 2017 02:49:14 +0000
Message-ID: <28029.c321137638@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-321137638
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change lets standalone gcc not add hardening flags, in which case it no longer matters to move them before command line arguments

I'm not sure who's making non-trivial use of gcc outside of a `nix-shell` environment (or an actual package build), considering that having dependencies is useful, and indeed that letting you manage multiple distinct build environments with `nix-shell` is one of Nix's largest selling points to the developer audience.

> Could you clarify how you build packages and their dependencies with debug info? Do you add separateDebugInfo = true; or NIX_CFLAGS_COMPILE to their definitions, or pass extra flags to configure/make/cmake, or modify their sources to build with debug info by default?

When I'm working in `nix-shell`, i.e. compiling my project by invoking my build system by hand, I expect `gcc -O0 -g` to do what it does in every other environment in the world. When I want a debug build of a dependency, that usually means changing the dependency's build configuration (i.e. passing flags to `configure` or `cmake`) because there's often more to getting a "debug build" of a project than simply passing `-g`, such as (but not limited to) different sets of preprocessor definitions.
