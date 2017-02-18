From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate KDE 4
Date: Sat, 18 Feb 2017 17:38:19 +0000
Message-ID: <15866.c280861441@nixpkgs.nixlore.dev>
In-Reply-To: <15866@nixpkgs.nixlore.dev>
References: <15866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15866#issuecomment-280861441
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I've made a first pass of the packages that need attention. Could you check my triage logic?

1. **Remove** the KDE 4 desktop itself, because the NixOS module for KDE 4 is gone. **Keep** the core libraries for the 17.03 release.
1. **Remove** third-party KDE 4 packages that provide plugins--e.g. control panel modules, widgets, themes--because they are not useful anymore.
1. **Remove** KDE 4 packages with updated releases for KDE 5 already in Nixpkgs.
1. **Remove** any KDE 4 package that doesn't have ongoing upstream development, i.e. a release or non-automated commit since Jan 1 2016. These will probably never be updated, so I don't see a reason to keep them.
1. **Remove** KDE 4 packages that do not have a maintainer in Nixpkgs, but **alert** the mailing list before merging the PR.
1. **Keep** KDE 4 packages that have KDE 5-based releases that are not in Nixpkgs yet, to maintain continuity while we wait for their maintainers to update them.
1. **Keep** KDE 4 packages with ongoing upstream development, even if they have not made a KDE 5 release yet. Ask the maintainer to package a development version if possible. These will probably be updated eventually, so it would be good to maintain continuity.

Sound good?
