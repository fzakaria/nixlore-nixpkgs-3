From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] planner: making Gantt and Resource Usage views usable
Date: Sat, 10 Dec 2016 10:03:10 +0000
Message-ID: <21012.c266195863@nixpkgs.nixlore.dev>
In-Reply-To: <21012@nixpkgs.nixlore.dev>
References: <21012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21012#issuecomment-266195863
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact the bug appears on NixOS does not automatically mean it's NixOS-specific. It might be reproducible on other systems as well (just not Arch). NixOS does not have its custom graphic libraries, so the issue does not seem to be NixOS-specific to me.

Furthermore, I've tested planner on both `master` and `release-16.09` branches, and can't reproduce the issue. What's your exact nixpkgs version?

The most probable cause is the wrong version of the underlying dependency, which is best solved by updating this dependency version (if it's not already updated as I don't see the issue).

From [the documentation for `GdkCapStyle`](http://www.manpagez.com/html/gdk2/gdk2-2.24.24/gdk2-Graphics-Contexts.php#GdkCapStyle) I can deduce zero-width lines are perfectly valid:
> GDK_CAP_NOT_LAST
> 
> the same as GDK_CAP_BUTT for lines of non-zero width. for zero width lines, the final point on the line will not be drawn.

I would like to see the response from the planner team as they may shed the light on this.
