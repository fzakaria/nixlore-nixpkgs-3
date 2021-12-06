From: "AleksanderGondek" <AleksanderGondek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengl: provide swrast as fallback when no GL drivers are found
Date: Mon, 06 Dec 2021 18:54:35 +0000
Message-ID: <62177.c987068984@nixpkgs.nixlore.dev>
In-Reply-To: <62177@nixpkgs.nixlore.dev>
References: <62177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62177#issuecomment-987068984
X-GitHub-Login: AleksanderGondek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Why did you remove addOpenGLRunpath from libglvnd? Looks like an accident to me.
> >
> >
> > Sorry i should have commented on that. But leaving it here leads to an infinite recursion because libglvnd -> addOpenGLRunpath -> mesa -> libglvnd. I am pretty sure it is unnecessary because it does not link against libGL or libEGL at all. It is the library used to detect which driver vendor you will need.
>
> `libglvnd` provides a generic `libGL`/`libEGL` that programs should link to and use. It is a dispatch library which figures out the `<vendor>`, `dlopen`s `libGLX_<vendor>`/`libEGL_<vendor>` and forwards calls to it. Possible vendor libraries are `mesa_drivers` (`libGLX_mesa`, ...) and `nvidia-x11` (`libGLX_nvidia`, ...).
>
> `libglvnd` needs to have `/run/opengl-driver/lib` in `RUNPATH` so that the vendor libraries are found by `dlopen` even in the absence of `LD_LIBRARY_PATH`. This was the whole point of #60985 and removing it would re-introduce #22760. The purpose of the `RUNPATH` is not to find `libGL`/`libEGL` but to find the vendor libraries.

Thank you!
