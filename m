From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libarchive: 3.8.10 -> 3.8.12
Date: Tue, 22 Dec 2026 18:14:47 +0000
Message-ID: <605866.c7962328705@nixpkgs.nixlore.dev>
In-Reply-To: <605866@nixpkgs.nixlore.dev>
References: <605866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605866#issuecomment-7962328705
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222181447.ZeBr9icZ4k2UNZeUF9CAnMCGs3sbPMmMJYYvwQNe91g@z>

>  This release also fixes XAR support, which was silently disabled in 3.8.10. Added a regression test to catch this in the future

Is this an upstream regression, or a Nixpkgs regression? If it's a Nixpkgs regression, what's the root cause? If it's an upstream regression, does this check really need to  live in Nixpkgs? Should other much more important archive formats be checked?

Why was it “disabled”? Or was it not disabled, but rather broken?

(A superficial check tells me it's the upgrade to 3.8.11 that fixes an oversight that made it not work in 3.8.10, while *still enabled*.)

In other words, what's the rationale for special-casing this check? Especially considering there seems to be no known related issue or defects that this would be "fixing".

Also, the commit message may be misleading, "Restore XAR support" initially reads to me like there was a concrete change in Nixpkgs that *restores XAR support*. This is an upstream changelog concern, not ours. Unless I'm missing something.

**Spoiler**
See https://redirect.github.com/libarchive/libarchive/pull/3673, which fixes the root cause of the issue, which was that a previous change changed how xml library support is handled in the autoconf parts of the build system. Upstream needs the regression check, not us, and to have it ran against both their build systems.

* * *

I'll add a note that this seems like a bunch of misc. changes bunched together into an "upgrade" commit. Unless I'm misunderstanding what "logical units" refer to in the commit conventions, I assume it is the product of the *target* of the change (e.g. `libarchive:`) and the *intent* of the changes (e.g. `3.8.10 -> 3.8.12`, cleanups, adding regression checks), as it has been the case in the past.

So I would expect to see discrete commits for:

 - Cleanups (should be a no-op, or as close to a no-op as feasible).
 - Arbitrary regression test for xar (if even relevant).
 - Re-enabling checks for musl (and if possible some hint as to why it now works in the commit message).
 - Package upgrade (and related patches removal).

Changes made so that a fellow contributor can understand the intent behind each logical changes, ~~if~~ whenever something breaks. Our fellow contributors need to be reasonably confident that the changes are what they claim to be when quickly looking through them. A large set of "kitchen sink" changes is an obstacle to understanding.
