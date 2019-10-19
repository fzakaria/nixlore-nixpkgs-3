From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: unstable-2019-07-28 -> 0.5.0
Date: Sat, 19 Oct 2019 20:46:36 +0000
Message-ID: <70971.c544196053@nixpkgs.nixlore.dev>
In-Reply-To: <70971@nixpkgs.nixlore.dev>
References: <70971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70971#issuecomment-544196053
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My question with diabdat.mpq is because the instructions say

> Copy diabdat.mpq from your CD, or GoG install folder, to the DevilutionX install folder; Make sure it is all lowercase.

That makes it sound like it's supposed to be sitting next to the executable, which obviously doesn't work with Nix (for any platform).

That said, after digging through all of the code it does appear that if it can't find the file next to the executable it falls back to `$HOME/.local/share/diasurgical/devilution/`, so the Nix install should work fine even on macOS. I just wish this was documented.
