From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Organize KDE packages correctly
Date: Mon, 27 Feb 2017 19:57:42 +0000
Message-ID: <23239.c282834197@nixpkgs.nixlore.dev>
In-Reply-To: <23239@nixpkgs.nixlore.dev>
References: <23239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23239#issuecomment-282834197
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks; it looks like most of the new failures are trivially either:
- Doesn't build with Qt 5.7 and needs to be pinned to Qt 5.6, or
- No longer inherit Qt dependencies from build tools that didn't actually need them, in which case the package simply needs an explicit Qt dependency.
