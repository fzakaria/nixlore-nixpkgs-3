From: "ashalkhakov" <ashalkhakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUstep packages for NixOS
Date: Tue, 01 Mar 2016 13:46:21 +0000
Message-ID: <5197.c190729385@nixpkgs.nixlore.dev>
In-Reply-To: <5197@nixpkgs.nixlore.dev>
References: <5197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5197#issuecomment-190729385
X-GitHub-Login: ashalkhakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay.

I took a look at my notes. Things that should mostly work:
- packaging software that depends on gnustep-make to build (one issue to deal with is the hard-coding of paths to various sensitive locations in GNUstep; to overcome this, I've patched gnustep-make such that it includes all .make files from all directories that are specified in the NIX_GNUSTEP_MAKEFILES_ADDITIONAL environment variable, instead of including $GNUSTEP_MAKEFILES/share/GNUstep/Makefiles/Additional/*.make, as it is usually done on other systems)
- gdomap daemon starts as root
- actual GNUstep applications have to be started via a wrapper script 
- gdnc, gpbs should start

What doesn't work:
- none of the major apps work (e.g. GWorkspace doesn't work)

GNUstep applications are written with the assumption that the state of the system is not fixed during compilation; e.g. GWorkspace IIRC depends on some other packages being installed as plugins to its own directories. I have no idea how to support this in NixOS.
