From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross glibc retains references to static gcc
Date: Mon, 07 Jan 2019 20:17:28 +0000
Message-ID: <35251.c452067553@nixpkgs.nixlore.dev>
In-Reply-To: <35251@nixpkgs.nixlore.dev>
References: <35251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35251#issuecomment-452067553
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we actually need to disable stripping anymore? Tracing back through git blame and the history of the glibc package, it seems like this might have initially been added by https://github.com/NixOS/nixpkgs/commit/c6b526495bc37e63b43c3fc17705cefac81fa904 in 2009 and was carried through all the updates since then. It wouldn't surprise me if it was no longer necessary, but someone should check if anything breaks.
