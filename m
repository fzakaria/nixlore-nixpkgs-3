From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Mon, 18 Apr 2016 12:41:45 +0000
Message-ID: <8567.c211362769@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-211362769
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one use case where @edolstra solution doesn't help. Not sure if it's possible to solve it idealistically, but nevertheless I'd like to write it down.

At https://github.com/snabbco/snabb, we run a bunch of tests against different hardware requirements (mostly networking cards). I'd like all commits to be tested on Hydra. If someone does `nix-build release.nix` at any commit, they'll get test results back (all logs are in $out of the test derivation). They can not run these tests locally, because hardware.

However, since `.git` changes through time, going back a few commits won't result into the same hash. We [use git extensively when generating the manual](https://github.com/snabbco/snabb/blob/master/src/doc/genbook.sh#L19).
