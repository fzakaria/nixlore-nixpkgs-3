From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Tue, 02 Jun 2020 14:59:56 +0000
Message-ID: <88012.c637599271@nixpkgs.nixlore.dev>
In-Reply-To: <88012@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#issuecomment-637599271
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought grahamcofborg would help me to check for those errors, well, I see that it isn't the case.
> I can't build it on my computer, it isn't powerful enough for this and would take too much time.

It does check for errors like this, and it's fine to use it for larger builds. I think it would've been preferable if you tried to test the build locally first though, just to see if the easy parts pass at all. Specifically the `configurePhase` changes could easily have been tested with a nix-build, without having to go through the rest of the whole build process.

> When I wrote it before opening a PR I was using the Github CI, but this require to put some file in the fork which shouldn't appear on the PR. I think I will place it again and delete it once everything is really ok.

The problem with that now is that you've triggered a GitHub Action build on both yours and this repository, and they appear to be much slower than the regular grahamcofborg builds (which have already passed awhile ago). Additionally, it seems the bot flagged your PR as a policy discussion, prolly for having that GitHub Action file.

---

Build completed on the bot. I'll try to spin up a local build later to test if it runs fine as well.
