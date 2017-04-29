From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: refactor, add options; tor-browser: package a version directly usable via nix
Date: Sat, 29 Apr 2017 20:24:38 +0000
Message-ID: <24733.c298192418@nixpkgs.nixlore.dev>
In-Reply-To: <24733@nixpkgs.nixlore.dev>
References: <24733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24733#issuecomment-298192418
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, current `master` doesn't apply `fix-debug.patch` to `firefox-esr-unwrapped`, proposed change does apply it, and `patch` complains that the patch has apparently been applied upstream.

`default.nix` in master doesn't differentiate between versions, it just
applies that patch whenever `debugBuild` is set and since its not set it
doesn't apply it for both derivations.

This patchset does the right thing: the patch shouldn't hurt when
`debugBuild` is off. But if it is already applied upstream it should be
removed from the corresponding derivation.

As I said, I haven't built the new Firefoxes yet. Feel free to fix it if
you did.
