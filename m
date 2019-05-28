From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengl: provide swrast as fallback when no GL drivers are found
Date: Tue, 28 May 2019 23:40:58 +0000
Message-ID: <62177.c496729491@nixpkgs.nixlore.dev>
In-Reply-To: <62177@nixpkgs.nixlore.dev>
References: <62177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62177#issuecomment-496729491
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did you remove addOpenGLRunpath from libglvnd? Looks like an accident to me.

Sorry i should have commented on that. But leaving it here leads to an infinite recursion because libglvnd -> addOpenGLRunpath -> mesa -> libglvnd. I am pretty sure it is unnecessary because it does not link against libGL or libEGL at all. It is the library used to detect which driver vendor you will need.

> Sorry, quick high-level question. I just realized, will this only work for non-NixOS Linux users without extra setup, due to the X11 nature of libGLX_mesa.so? Maybe I'm missing something, but I didn't see any documentation telling macOS users to install XQuartz when they install nix.

Yeah swrast utilizes the xlib API to do rendering (see [1.4 What's the difference between "Stand-Alone" Mesa and the DRI drivers](https://www.mesa3d.org/faq.html#part1) for a better explanation). This will only work on X11 systems. AFAICT you can't use swrast with XQuartz at all. This really isn't a problem on macOS because we can provide OpenGL.framework which contains Apple's proprietary libGL driver.  Luckily, it supports all Apple hardware, and we don't have to mess with libglvnd at all. This will all become a huge problem though if apple ever decides to remove opengl support from macOS! I don't think even Apple would do that though.
