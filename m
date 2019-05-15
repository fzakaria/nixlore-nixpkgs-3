From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxslt: make ID generation deterministic
Date: Wed, 15 May 2019 13:57:01 +0000
Message-ID: <61478.c492665728@nixpkgs.nixlore.dev>
In-Reply-To: <61478@nixpkgs.nixlore.dev>
References: <61478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61478#issuecomment-492665728
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, having looked closer at the patch reviews, I'm not sure this should be merged

Quoting https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=902051

>  It's not immediately clear how the patch can be fixed, since it relies
on an assumption that is no longer valid.  Thus, I think the patch
should be backed out until we can figure out the correct way to make
generate-id() deterministic.  Unfortunately, this will cause a
regression in reproducibility, but I think that's outweighed by the
breakage.

I'll defer to somebody else to determine what to do, but if we do want this, it needs to go via `staging`.
