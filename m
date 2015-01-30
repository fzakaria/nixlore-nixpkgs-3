From: "ashalkhakov" <ashalkhakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUstep packages for NixOS
Date: Fri, 30 Jan 2015 10:49:28 +0000
Message-ID: <5197.c72184042@nixpkgs.nixlore.dev>
In-Reply-To: <5197@nixpkgs.nixlore.dev>
References: <5197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5197#issuecomment-72184042
X-GitHub-Login: ashalkhakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: I remember that. Sorry for the confusion; there isn't much to review (yet). Although, you might want to take a look at the .nix expressions.

I've introduced some Nix-specific environment variables and a runtime wrapper. GWorkspace doesn't work (raises an exception, probably has to do with the gdomap/gdnc daemons), and there are still some issues with Gorm and ProjectCenter (e.g. it will always fail to find gdb and gmake, looking for /usr/bin/gdb and /usr/bin/gmake, both requiring a patch).

How to deal with the following situation? Gorm is not required to build ProjectCenter, but ProjectCenter will invoke Gorm at runtime if it is present. Does it mean that Nix will have to re-wrap the existing ProjectCenter binary to include Gorm into the runtime environment when Gorm is installed?
