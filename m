From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] Unify kernel builds
Date: Tue, 26 Mar 2013 12:03:39 +0000
Message-ID: <412.c15454173@nixpkgs.nixlore.dev>
In-Reply-To: <412@nixpkgs.nixlore.dev>
References: <412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412#issuecomment-15454173
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great stuff. However, some issues/concerns:
- The nvidia_x11 driver (linuxPackages_3_7.nvidia_x11) no longer builds.
- Why is there a "linux-sources" derivation?
- Why is the "dev" output so big (1.2 GB, plus a dependency on linux-sources for another 548 MB)? Under what circumstances is "dev" pulled in? For instance, if my configuration uses some kernel package (like nvidia_x11), does that mean I need to pull in 2 GB in build-time dependencies every time?
