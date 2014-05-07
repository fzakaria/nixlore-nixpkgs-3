From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Wed, 07 May 2014 11:34:54 +0000
Message-ID: <2447.c42416313@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-42416313
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra so could we at least move the symlink into config.nix.stateDir (/nix/var) so that it will work on all systems? Right now, nixpkgs can't do timezone calculation on other platforms. If glibc is compiled with the /var/nix/zoneinfo as a default, it will work everywhere (as long as the zoneinfo is symlinked there of course).
