From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.table: 1.9.20 -> 1.9.21
Date: Tue, 29 Jan 2019 12:56:58 +0000
Message-ID: <53080.c458529886@nixpkgs.nixlore.dev>
In-Reply-To: <53080@nixpkgs.nixlore.dev>
References: <53080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53080#issuecomment-458529886
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebase creates a new changeset, so does not entail superflous commits (perhaps you're thinking of merging master into the PR branch?).  You will need to force-push the branch after rebasing, however.

I generally disagree that you necessarily need to check in both the bump and the changelog to master at the same time.  The changelog pertains to the next NixOS release; to my mind, preparing that changelog is a separate concern from ordinary package bumps.
People running NixOS from random checkouts must be expected to read the git log (which I think is the appropriate medium for incompatibility notices).  In that sense, splitting things up does help, because it doesn't block updating a package due to conflicts in (what I consider) an unrelated piece of the repo (the NixOS changelog).

If you want to solve the underlying problem of incompatible edits, maybe propose per-package changelogs/warnings or something.  Some mechanism for delivering important info pertaining to package updates to end-users apart from the git log would be great (ala `eselect news`), but that seems outside the scope of this PR.
