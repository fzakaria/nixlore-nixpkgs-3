From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Wed, 09 Aug 2017 02:31:02 +0000
Message-ID: <28029.c321135185@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-321135185
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this change actually do that? I thought everyone was pretty much in agreement that nix-shell should always provide exactly the build environment, lest testing become a nightmare.

This change lets standalone `gcc` not add hardening flags, in which case it no longer matters to move them before command line arguments. `nix-build` and `nix-shell` continue to make `gcc` add them by default.

Could you clarify how you build packages and their dependencies with debug info? Do you add `separateDebugInfo = true;` or `NIX_CFLAGS_COMPILE` to their definitions, or pass extra flags to `configure`/`make`/`cmake`, or modify their sources to build with debug info by default?
