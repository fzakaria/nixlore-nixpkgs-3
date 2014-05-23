From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Fri, 23 May 2014 11:44:27 +0000
Message-ID: <2447.c43999516@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-43999516
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So in summary:
- glibc should refer to /usr/share/zoneinfo
- On NixOS, TZDIR should be set to /etc/zoneinfo
- Various places, like the sudoers file, need tweaking so TZDIR is inherited
- There should be a central environment variable configuration that gets loaded in the user shell shell for both NixOS and NixPkgs use cases

Right?
