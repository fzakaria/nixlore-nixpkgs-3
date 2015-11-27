From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make mkDerivation lazier
Date: Fri, 27 Nov 2015 11:19:24 +0000
Message-ID: <11094.c160118060@nixpkgs.nixlore.dev>
In-Reply-To: <11094@nixpkgs.nixlore.dev>
References: <11094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11094#issuecomment-160118060
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR mixes two things into one patch: there is (1) a general re-factoring that's uncontroversial, IMHO, and that could me merged today. Then, there is (2) a change to the semantics of `mkDerivation` that is highly desirable, but difficult to get right and that needs changes to other tools before it can be merged. Personally, I'd like to see the (1) part factored out into a separate PR that we can merge now and (2) re-based on top of that patch. That would give us the benefit of (1) regardless of whether (2) is going to be merged or not, and it should dramatically simplify the patch complexity of (2), which makes it easier to review and easier for people to understand.

Generally speaking, we cannot merge (2) until we have the necessary companion patches for Hydra and `nix-env` available. The change to `nix-env` in particular forces a bit of a delay on us because we'll need the new version of Nixpkgs that contains the sematic change from (2) to depend on Nix 1.11 as old versions can no longer handle the package database correctly after the semantics of `mkDerivation` have changed. The required change to Hydra is less critical as Hydra is an unreleased "use at your own risk" kind-of program, and people who run it are expected to be able to cope with these kind of changes. Still, Hydra needs to be adapted to deal correctly with packages that set `meta.broken = true`.
