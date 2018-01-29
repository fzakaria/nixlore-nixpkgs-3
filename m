From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa_drivers_glvnd: init
Date: Mon, 29 Jan 2018 11:22:48 +0000
Message-ID: <34282.c361216274@nixpkgs.nixlore.dev>
In-Reply-To: <34282@nixpkgs.nixlore.dev>
References: <34282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34282#issuecomment-361216274
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Jan 29, 2018 at 06:45:40AM +0000, gnidorah wrote:

@gnidorah
> We discussed this on IRC already:
> > vcunat: ... but it's difficult to find time for larger changes (or more risky ones).
> > gchristensen: it still requires holistic thinking about how it interacts with the rest of the systems
> 
> So not now, sorry. The next step is also drop that `LD_LIBRARY_PATH=/run/opengl-driver/lib` hack, once all drivers are ready to by picked by libglvnd.
>

I seen discussion, but decide answer here, because I seen it few hours
after it happens.

I would like to drop `LD_LIBRARY_PATH=/run/opengl-driver/lib` hack as
well, but libglvnd still need something like this, to found their
`libGL_$VENDOR.so.0`. But it would be nice, to move this hack to
dedicated variable like LIBGL_VENDOR_PATH.

Anyway, I like to support move into this direction, so I would like to
join efffort, and working on small steps.

One of following steps should be make default aliases `libGL` and
`libGLU` (for mesa-nonglu and mesa respectively), and replace direct
references on mesa everywhere with `libGL`/`libGLU` (this shouldn't
cause any hash changes).

Then we can one time replace `libGL` with `libglvnd` as default libGL
provider. (One reason, why I not tried it yet -- it take 2-3 days to full
rebuild).

> -- 
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/34282#issuecomment-361154091
