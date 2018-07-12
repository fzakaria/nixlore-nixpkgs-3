From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Rebar3 package
Date: Thu, 12 Jul 2018 19:20:21 +0000
Message-ID: <38966.c404622157@nixpkgs.nixlore.dev>
In-Reply-To: <38966@nixpkgs.nixlore.dev>
References: <38966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38966#issuecomment-404622157
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started taking a look at this. As a test I've only updated `rebar3-open` (the version that does not apply the hermeticity patch) and that is a pretty straightforward update.

Blockers currently seem to be:

1. The package index in the `erlang-nix` repository needs to be updated (see [here](https://github.com/erlang-nix/hex-pm-registry-snapshots) and in the file `hex-registry-snapshot.nix` in nixpkgs).

2. The hermeticity patch needs to be updated for the newest rebar3 version.

I'm going to take a look at how involved 2. is going to be, but the patch seems to be small and relatively simple. As for 1., it seems that only @gleber has the rights to update that repository so we'd need him to do it and/or set up an alternative mirror of the registry index.

Maybe there is even a better place to host this file?
