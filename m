From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Git v3 breaking changes planning
Date: Tue, 29 Dec 2026 21:25:54 +0000
Message-ID: <567918.c8200385970@nixpkgs.nixlore.dev>
In-Reply-To: <567918@nixpkgs.nixlore.dev>
References: <567918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567918#issuecomment-8200385970
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has anyone checked how nix tolerates git's reftable format after the libgit2 upgrade? I set most of the git v3 features to default on personally to help myself identify where things break in the stuff I use and I know that I've had issues with nix throwing a fit when doing anything related to reftable-enabled git repos.

At least some of this should be covered by the testing I've been running with `withBreakingChanges = true`, but I haven't done anything targetted specifically at Nix + reftables. Is there a specific scenario you're concerned about? For the most part, I'd expect Nix to not care about the repository storage format provided libgit2 can handle it...
