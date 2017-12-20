From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optimize Nix build CPU utilization with NIX_MAX_CORES
Date: Wed, 20 Dec 2017 16:16:15 +0000
Message-ID: <31965.c353107930@nixpkgs.nixlore.dev>
In-Reply-To: <31965@nixpkgs.nixlore.dev>
References: <31965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31965#issuecomment-353107930
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are the semantics of `NIX_MAX_CORES` and `NIX_BUILD_CORES`?

Both parameters limit the parallelism of the build.
- `NIX_BUILD_CORES` caps the number of CPU-intersive processes a build may start.
- `NIX_MAX_CORES` caps the number of CPU-intersive processes that may be running on the system at any given time (or on average).  (Regardless of who started them. On Linux it is implemented by looking at `/proc/loadavg`.)

`NIX_MAX_CORES` was not meant to be an option (of Nix), it was meant to be a common value (in Nixpkgs) for use by `make` and `ninja` (the only tools implementing this feature) because the invocations of `make` and `ninja` are a bit scattered around Nixpkgs, and because `make` and `ninja` are defined in two different places yet need this shared value.

> I don't understand the implications of this PR.

When `NIX_BUILD_CORES = $(nproc)`, it has almost no effect.  When `0 < NIX_BUILD_CORES < $(nproc)`, it allows `make` and `ninja` to utilize all cores.  Currently they are restricted to keep load average at `$NIX_BUILD_CORES`, underutilizing CPU when there are more cores available.

@grahamc and @vcunat consider(ed) setting `NIX_BUILD_CORES < $(nproc)` on some Hydra machines, especially aarch64. This is why I made this PR (and also because capping load average with NIX_BUILD_CORES does not make sense). It might be a worthwhile experiment, but currently I do not expect the result to be positive.
