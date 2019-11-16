From: "notgne2" <notgne2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR fails to load into games
Date: Sat, 16 Nov 2019 23:10:44 +0000
Message-ID: <71554.c554683231@nixpkgs.nixlore.dev>
In-Reply-To: <71554@nixpkgs.nixlore.dev>
References: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554#issuecomment-554683231
X-GitHub-Login: notgne2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can also reproduce with a Vive Pro on my system. I tried moving Steam from my home-manager packages to system packages (fixes some issues with Steam URI stuff it seems), but didn't change anything. I also attempted to setcap the file myself but hit a library error, so tried wrapping the file in a script with LD_PRELOAD, but that failed with the "Something is wrong" error. Tried adding `libcap` and `libcap.lib` to Steam's `extraLibraries` but as mentioned above did not help.

tl;dr I couldn't find any workarounds at all, or system (mis-)configurations causing it.

If anybody cannot reproduce this but has any ideas I'm happy to try poking around with things some more, and potentially working into a true fix.
