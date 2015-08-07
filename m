From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Fri, 07 Aug 2015 14:34:53 +0000
Message-ID: <8299.c128715921@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-128715921
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cpages Steam doesn't really ship any binaries (`cgc`, `cgfxcat`, `cginfo`, `gdialog`, `zenity`). The main difference is that NixOS does all the library handling instead of steam. This way we get rid of most problems while the remaining ones are easy to fix (we cannot fix the stuff steam does wrong). This means (accordingly to @abbradar points in one of the previous posts):
- no `LD_PRELOAD` errors; Runtime libraries do work now as they should. Deploying NixOS ones isn't really needed as the precompiled libs are good enough. We could also compile the runtime our self if using precompiled stuff is unwanted or replace libraries which do not infringe any version checks.
- we can replace certain steam libraries with system ones were we see benefit (OpenAL for example)
- we can add different/missing versions of libraries and add support for quirky games
- with the default runtime behavior we don't have any control about where a game looks for libraries. This is especially painful when a game launches another program like a level editor.

All in all with this patch all games I have tested till now work properly while some won't with the default steam runtime and others won't with the NixOS only runtime. This change is more a door opener for future enhancements. Further we can still use NixOS libraries while deploying original ones where it fails. However for these optimizations we need feedback and a lot of testing that is why my initial patchset does not do anything too adventurous.
