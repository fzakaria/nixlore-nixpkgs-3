From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Wed, 29 Aug 2018 14:50:08 +0000
Message-ID: <45744.c416982247@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#issuecomment-416982247
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to implement this as a setup hook, in order not to bloat stdenv and to make it easier to iterate (since a change to the phase metrics hook won't require a rebuild of everything). So users would enable metrics by adding
```
buildInputs = [ phaseMetrics ];
```
to their Nix expression, where
```
phaseMetrics = makeSetupHook ../build-support/setup-hooks/phase-metrics.sh;
```
in `all-packages.nix`.

This will still require some hooks to be added to stdenv though, e.g. a `prePhaseHook` and `postPhaseHook` called from the phases loop in `genericBuild`.

@grahamc We definitely can't enable this for most packages since it breaks binary reproducibility.
