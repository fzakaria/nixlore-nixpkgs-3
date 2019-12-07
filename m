From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefox: 70.0.1 -> 71.0
Date: Sat, 07 Dec 2019 13:32:36 +0000
Message-ID: <74905.c562851608@nixpkgs.nixlore.dev>
In-Reply-To: <74905@nixpkgs.nixlore.dev>
References: <74905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74905#issuecomment-562851608
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this on release-19.09 (in my case one symptom was that riot couldn't decrypt messages in encrypted rooms - in case anyone else stumbles upon this) and the revert fixes the problem.

Folks who use channels rather than the git branches to build their systems (latest channel release for 19.09 was 8 hours ago which means that this package is part of it) can work around the issue by either using `firefox-bin` for now or by including the firefox package from the git branch (e.g. `(import builtins.fetchGit ... {}).firefox`) rather than `pkgs.firefox`, it seems as most of the build artifacts in the binary cache for firefox can be reused, at least I didn't have to rebuild :)
