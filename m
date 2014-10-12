From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox not fit for use
Date: Sun, 12 Oct 2014 07:42:26 +0000
Message-ID: <4474.c58776435@nixpkgs.nixlore.dev>
In-Reply-To: <4474@nixpkgs.nixlore.dev>
References: <4474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4474#issuecomment-58776435
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I don't know how to reproduce it, but it happened when I clicked on the "view link on Github" link. When I tried this again, it wasn't triggered. Update: Without any extensions enabled this issue still happens. 

@vcunat Yes, this is an upstream bug.

I would consider it to be a nice thing if the firefox version in nix, would install a debug build of Firefox automatically in the background if there is more than enough space available and concurrently it would then ask the user whether he wants that to actually happen and automatically restart with the same tabs, etc., but then in a fully instrumented build, perhaps even running in gdb. That way, such issues could be identified easily. If the user doesn't want that to happen, the Firefox installation process in the background is aborted and cleaned up.
