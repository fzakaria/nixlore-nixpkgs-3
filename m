From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging x-updates
Date: Wed, 22 May 2013 14:23:15 +0000
Message-ID: <490.c18281670@nixpkgs.nixlore.dev>
In-Reply-To: <490@nixpkgs.nixlore.dev>
References: <490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490#issuecomment-18281670
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All is working well for me, I love the fontzies :)

Anyway, it seems xf86-video-vmware-13.0.1 is broken though.
Can't find xatracker.

On Tue, May 21, 2013 at 8:08 AM, Vladimír Čunát notifications@github.comwrote:

> Yes, (1) and (3) is certain and has not changed in x-updates. libGL is
> overridden by the current opengl driver (/run/opengl-driver{,-32}). We have
> LD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib.
> 
> Now if you're running one of mesa drivers, there's no
> /run/opengl-driver{,-32}/lib/libGL_. This has changed now, so we can either
> do (2) or add link from mesa_drivers to mesa's libGL so we always have some
> version on /run/opengl-driver_ (seems more consistent anyway).
> 
> How did you do (2) up to now? Left without RPATH to mesa? Don't they
> sometimes need libGLU? This one got split away from mesa upstream, but now
> we have it in the combined "mesa" attribute (original is mesa_noglu).
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/490#issuecomment-18190896
> .
