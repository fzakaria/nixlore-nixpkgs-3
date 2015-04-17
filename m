From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Plex Media Server
Date: Fri, 17 Apr 2015 05:05:53 +0000
Message-ID: <7418.c93893797@nixpkgs.nixlore.dev>
In-Reply-To: <7418@nixpkgs.nixlore.dev>
References: <7418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7418#issuecomment-93893797
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've fixed the issue.

The `Resources` directory remains read-only. The database files are moved to `base_*` and replaced with symlinks to `/var/lib/plex/.skeleton/*`. On startup, the systemd service just throws them all into that folder and Plex doesn't crash due to read-only databases.

At this point, I would consider this ready for merging.
