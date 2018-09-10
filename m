From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Mon, 10 Sep 2018 03:32:33 +0000
Message-ID: <37369.c419777700@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-419777700
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Sep 09, 2018 at 04:02:54PM -0700, Jan Malakhovski wrote:
> > This broke glfw and/or libepoxy, whichever one tries to find libGL.so.1. It also broke zsnes.
> 
> Can you give examples in "I run this, I get this error" format so I could try to reproduce those?
> 

I'd like to see "how-to-reproduce" as well.

> > https://github.com/anholt/libepoxy/blob/master/src/dispatch_common.c#L192
> 
> Can they just run pkg-config or something? Hardcoding library names with their versions looks rather strange to me.
> 

These names are standard and their sonames bound to api versions as
well.

Actually it have two solutions:

1. add libglvnd to `/run/opengl-drivers` (replace just link to
mesa-or-nvidia with link merged tree of all listed drivers). Personally I
prefer to have it configurable.

2. patch all GL loaders with full paths to libGL.so.1 and friends
(resolved to `${libglvnd}/lib`). Even if `libepoxy` load libGL
dynamically -- `libGL.so.1` still be explicit dependency, and full path
provide trackable source of it.
