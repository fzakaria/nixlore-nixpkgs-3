From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: 1.180.0 -> 1.190.0
Date: Sat, 26 Dec 2026 21:18:47 +0000
Message-ID: <607363.c8103511623@nixpkgs.nixlore.dev>
In-Reply-To: <607363@nixpkgs.nixlore.dev>
References: <607363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607363#issuecomment-8103511623
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just hopping in here to make a note that at least on my system semgrep is broken on current nixpkgs due to the recent python updates and this seems to extend to downstream consumers of semgrep as well. idk if it's worthwhile to split that out into a dedicated hotfix in the meantime or if it's preferable to just wait until this version update is out.

`semgrep` 1.180.0 only accepts `tomli` 2.4.x, and master has had 2.5.0 since the staging-next merge on Dec 24.

This PR fixes that for `semgrep` and `route-detect`. I'd rather not split out a hotfix, since this one builds on all three platforms and I'll mark it ready now.

`python3Packages.semgrep`, and with it `libsast` and `whispers`, will stay broken: semgrep still needs `mcp` v1. That's a separate problem.
