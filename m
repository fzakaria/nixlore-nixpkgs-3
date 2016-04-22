From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Set --confloaddir=/etc/mpv
Date: Fri, 22 Apr 2016 09:31:55 +0000
Message-ID: <14859.c213353276@nixpkgs.nixlore.dev>
In-Reply-To: <14859@nixpkgs.nixlore.dev>
References: <14859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14859#issuecomment-213353276
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a big fan of `programs.*.enable` options because 1) it's a non-standard style of installing programs (users have to know that they're supposed to use the option, rather than `environment.systemPackage`); 2) it doesn't work when the package is installed via `nix-env`; 3) it doesn't work on non-NixOS systems.

I guess the ideal would be to patch `mpv` to use `/etc/mpv/encoding-profiles.conf` if it exists, and fall back to `$out/etc/mpv/encoding-profiles.conf` otherwise. However, maybe we can also just ignore this problem... (I for one didn't even know mpv did encoding.)
