From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Wed, 21 May 2014 16:27:13 +0000
Message-ID: <2447.c43780640@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-43780640
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting zonedir to /usr/share/zoneinfo in Glibc seems like the easiest thing to do to fix the situation on non-NixOS systems. The only downside is that it reduces purity of non-chroot, non-NixOS Nix builds.

NixOS however should not create /usr/share/zoneinfo but use $TZDIR. If there are places that don't set it properly (cron?) then those should be fixed.
