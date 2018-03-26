From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Mon, 26 Mar 2018 20:39:44 +0000
Message-ID: <36978.c376304098@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-376304098
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect the -SELINUX in systemd build config prevents it from working, so we would probably have to override and rebuild systemd. Don't know how to do that (it's a separate NixOS repo ?).
> Anyway, this situation looks already better than selinux 2.4 which caused systemd-related kernel backtraces...

I believe that means it wasn't available at compile-time (or that we forced it off with `-Dselinux=false`, which we don't)-- which seems like a good starting point.  No clue what else might need changing, if anything, though.

Also, yay!
