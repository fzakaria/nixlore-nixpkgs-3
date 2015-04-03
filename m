From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use libvpx-git on Darwin
Date: Fri, 03 Apr 2015 18:35:20 +0000
Message-ID: <7156.c89384997@nixpkgs.nixlore.dev>
In-Reply-To: <7156@nixpkgs.nixlore.dev>
References: <7156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7156#issuecomment-89384997
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with the git is it is likely there are breaking api changes so some packages may fail to build against it (vp9 is guaranteed to break things, although most applications only use vp8 which in theory should be stable).

I need to cleanup a few things in the build which should make it easier to get working.  PIC needs to be enabled for darwin on the stable release.  Some features might have to be overridden as well for darwin.

https://trac.macports.org/browser/trunk/dports/multimedia/libvpx
Looks like macports has a few patches that fix libvpx's really broken build system for darwin.  For some reason they though it was a good idea to have a separate targets for each darwin version.  I will look at adding these patches, but I need to double check some of the changes.  The patches would also do away with the mess I added to `crossAttrs`.

Libvpx's configure script is based on the terrible ffmpeg configure script, which they managed to make worse and split into multiple files making it harder to follow.
