From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Plex Media Server
Date: Fri, 17 Apr 2015 03:24:33 +0000
Message-ID: <7418.c93885341@nixpkgs.nixlore.dev>
In-Reply-To: <7418@nixpkgs.nixlore.dev>
References: <7418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7418#issuecomment-93885341
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't heard back from the Plex people, but I did run a diff on the base resources directory and the one that was copied to `/var` and it looks like none of the files in are being changed (aside from .pyc files being added due to Python).

According to what they've said on Twitter, Plex only uses the files in the `Resources` directory as base files, which it copies to its directory in `/var/lib`. If this is true (as it seems to be), then the `Resources` directory _should_ be included with the read-only files in the Nix store, however, the issue with this is that when Plex starts up, it attempts to open some SQLite databases in the `Resources` directory (although it evidently doesn't modify them). Since the directory is read-only, SQLite chokes and spits out an error when opening the database files, causing Plex to fail to start. I guess a solution to this would be to just put the database file in a mutable location and copy it there on every startup. This still seems a bit too hacky, though.
