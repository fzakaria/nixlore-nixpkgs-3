From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add phoebus
Date: Tue, 12 Jan 2016 19:14:24 +0000
Message-ID: <11301.c171020200@nixpkgs.nixlore.dev>
In-Reply-To: <11301@nixpkgs.nixlore.dev>
References: <11301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11301#issuecomment-171020200
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a1russell I think that there should be no problem with ~~making symlinks work~~ moving from symlinks (albeit for some corner cases; *cough* dfhack *cough*). Rather, they are convenient because of two reasons:
- Space saving
- A "flag" that user hasn't changed the file

The second property of symlinks are nicely exploited in my PR:
1. It creates a bunch of symlinks in the user profile, replacing existing symlinks.
2. If the user wants to e.g. modify raws or apply some theme not yet in `nixpkgs`, he can do `cp -L` and modify to his heart's content.
3. That way the script knows if the user has changed something (we got an actual file/directory instead of a symlink) and won't touch it anymore.
4. If the user hasn't touched anything, he gets Dwarf Fortress upgrades hassle-free (sans savegames compatibility). If he did, he's on his own, but he knows that.
