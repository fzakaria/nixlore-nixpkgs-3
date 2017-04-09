From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run xpra using Xdummy in parallel with desktop X environment
Date: Sun, 09 Apr 2017 04:57:22 +0000
Message-ID: <24652.c292764232@nixpkgs.nixlore.dev>
In-Reply-To: <24652@nixpkgs.nixlore.dev>
References: <24652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24652#issuecomment-292764232
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to sort out a service, probably in a similar manner to either the emacs daemon or xinetd.

Here's what I'm thinking right now:
* xpra needs $DISPLAY for each X server process
* The most flexible approach is to do this similar to xinetd, specifying a list of values for $DISPLAY and then the appropriate configuration for each (eventually including allowing access to more than one user, as that is a possible use case).
* It also makes sense to provide a simple "service.xpra.enable" or similar that defaults to DISPLAY=:$UID or something sensible (auto-setup one process per user)

Note that all instances would share the same xpra & xorg derivations: the only real difference are things that are set at runtime through the xpra config.
