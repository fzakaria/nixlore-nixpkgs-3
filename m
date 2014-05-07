From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Wed, 07 May 2014 09:24:48 +0000
Message-ID: <2447.c42406137@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-42406137
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Historical footnote: the timezone data actually used to be part of Glibc, but was removed at some point (167df7ad320dea50082d467dc9f0f205aa0b8b16). That was generally a good thing, because it meant we didn't have to rebuild the entire system anymore just to update the timezone data. However, it is annoying that it requires setting $TZDIR if $TZ is set. I don't see an ideal solution right now...
