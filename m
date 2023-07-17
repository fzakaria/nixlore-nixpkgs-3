From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Mon, 17 Jul 2023 11:48:10 +0000
Message-ID: <49862.c1637967688@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-1637967688
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I re-implemented this so that @edolstra and @antislava objections of

> No, we expressly switched to `source` last year to prevent the situation where every fetcher produced different store paths. This meant that (for instance) switching from `fetchGit` to `fetchTarball` would trigger a rebuild. See NixOS/nix#904.

> In my (limited) experience switching from a github repo and fetchFromGitHub to its `git clone --mirror` and `builtins.fetchGit` _did_ produce the same store paths and _didn't_ cause rebuilds, i.e. the desired behaviour which I didn't take for granted. I guess you have more experience, in particular when this is not the case (my scope was mainly haskell projects so far).

no longer apply.

This version is much more efficient now, too.

In retrospect, this all seems a little ironic as in the 5 years since those objections were made Nixpkgs actually moved in the direction of assigning more and more random derivation names to `fetch*` derivations (like, at the moment `fetchFromGitHub` and `fetchgit` don't even try to generate the same derivation, `fetchhg` prepends "hg-archve" now...), but keeping the derivations the same where possible does make some sense, so now this patchset fixes it. But since the homogeneity of `fetch*` names became worse in the last 5 years, this now is a huge mass-rebuild.

Personally, I still think that my original approach of tagging the derivation with its fetcher (like "whatever-github-sourse" or "whatever-fetchgit-source" instead of "whatever-source") has its advantages: changing the fetcher will force a rebuild, which is inefficient, yes, but it will also force you to re-verify that the resulting derivation can actually be fetched from the new source with the given hash, which, in my experience, was a common issue with Nixpkgs 5 years ago, when people commonly switched between `fetch*` functions, and then neglected to run  `nix-store -r --check` after. This is not much of an issue on `master` at the moment, yes, exactly because at the moment switching between `fetch*` functions forces a rebuild.
