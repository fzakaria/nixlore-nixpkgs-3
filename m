From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Sun, 04 Nov 2018 16:50:48 +0000
Message-ID: <49684.c435685724@nixpkgs.nixlore.dev>
In-Reply-To: <49684@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#issuecomment-435685724
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can certainly backtrack of the src refactoring but I would find this pretty sad given that virtually all the dune packages that I refactored took their sources from GitHub. Furthermore, this setup makes it simpler for package maintainers to use the dune-release tarball if it is available (just set `dune-release = true`). In the previous setting, switching from one setup to the other was significantly more complicated. Of course, I can also keep only the shared `unpackPhase` when `dune-release = true` is set.
I don't see any issue in changing the hash when doing this refactoring (switch from fetch unpacked to fetch). It's not bringing any complexity *after* the refactoring.
