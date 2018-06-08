From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fvwm: 2.6.7 -> 2.6.8
Date: Fri, 08 Jun 2018 12:39:08 +0000
Message-ID: <41565.c395748236@nixpkgs.nixlore.dev>
In-Reply-To: <41565@nixpkgs.nixlore.dev>
References: <41565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41565#issuecomment-395748236
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a fairly minor release, and it Works for Me.  It does restart X, though, which is annoying.  I haven't looked too deeply into the window manager setup; is there a way to prevent X from restarting (and just keep running the old fvwm until X restarts for some other reason)?  (Or, is there any effort in the works to warn what services will be restarted by a `nixos-rebuild upgrade`?  That seems like a reasonable thing to do in general...)

Also, according to the [release notes](https://github.com/fvwmorg/fvwm/releases), "fvwm-menu-desktop(1) now requires python3 as an explicit dependency."  We should probably be pulling in python3 for this, but given that it currently doesn't work in fvwm 2.6.7, it can be a separate PR.
