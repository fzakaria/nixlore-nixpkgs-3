From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flashplayer: 11.2.202.644 -> 24.0.0.186 [Critical security fix]
Date: Thu, 22 Dec 2016 13:38:55 +0000
Message-ID: <21337.c268801233@nixpkgs.nixlore.dev>
In-Reply-To: <21337@nixpkgs.nixlore.dev>
References: <21337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21337#issuecomment-268801233
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc added debug versions and standalone versions. The standalone versions are now 64 bit rather than 32 bit.

Bad news: the source URLs of debug versions and standalone versions don't contain version numbers (e.g. https://fpdownload.macromedia.com/pub/flashplayer/updaters/24/flash_player_npapi_linux_debug.x86_64.tar.gz), so that the packages will be broken when Adobe updates the archive files.
Minor problem: standalone versions crash with unhandled SIGSEGV when quitting. For other normal operations, it works fine.

We can merge them anyway.
