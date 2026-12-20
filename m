From: "mdonoughe" <mdonoughe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam, xivlauncher: Time in game for FFXIV (XIVLauncher) and FFXI (steam) is incorrectly reported
Date: Sun, 20 Dec 2026 07:39:19 +0000
Message-ID: <279893.c7882752799@nixpkgs.nixlore.dev>
In-Reply-To: <279893@nixpkgs.nixlore.dev>
References: <279893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279893#issuecomment-7882752799
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was doubly fixed. Steam Runtime was changed to set TZDIR to point at the zoneinfo files that it bundles in its sandbox, and NixOS glibc was changed to default to the standard zoneinfo location instead of a non-existent location when TZDIR is not set, which is the same location where Steam Runtime puts its zoneinfo files.
