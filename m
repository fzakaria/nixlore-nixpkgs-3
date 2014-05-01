From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Thu, 01 May 2014 20:01:40 +0000
Message-ID: <2447.c41950251@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41950251
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well look what I found :laughing: 
The timezone data is already being presented at `/etc/zoneinfo` (by the config/timezone module change in https://github.com/NixOS/nixpkgs/commit/447691836abd4d5f3a79492ad5b81f98c5839f8b ).
So this means option 2 is already in effect on NixOS, and libc should look for the data at /etc/zoneinfo.
In fact, right now it's already looking in the wrong place, at share/zoneinfo in its own derivation directory. So this needs fixing anyway.

@klao Can you change your patch so it doesn't depend on tzdata but it does set the location to /etc/zoneinfo? (or some nix build configuration setting, see next paragraph)

BTW, when using nixpkgs on another system, libc will be looking in that non-existent directory. So that's not right.
@edolstra: how about presenting the tzdata for the current system at `/nix/var/zoneinfo`? That way libc does the right thing on any nix installation, and nix needs to symlink the correct directory at install time, and nixos at system rebuild time.
