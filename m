From: "nuxeh" <nuxeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pi-hole
Date: Mon, 11 May 2020 18:25:11 +0000
Message-ID: <61617.c626874076@nixpkgs.nixlore.dev>
In-Reply-To: <61617@nixpkgs.nixlore.dev>
References: <61617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61617#issuecomment-626874076
X-GitHub-Login: nuxeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been a while, but I have the pi-hole tools (`pihole` and `pihole-FTL`) packaged and working, and the web interface running. Now I'm just working on the modules, and configuring it all to work as it should.

It's not the easiest project in the world to package, lots of hard-coded paths for the files it needs at runtime, many of which have a mysterious function that needs some research to find out what it's needed for, across quite a lot of bash scripts. Also a couple of small hurdles needed to be overcome to get FTL building with the currently packaged Nix build tools and libraries, and being able to have it spawned by systemd correctly at runtime.

When it's doing something useful, I'll put it on a branch/draft PR so that anyone who's interested can test it.
