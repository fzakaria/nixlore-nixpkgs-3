From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDL2 pkg-config requires x11.
Date: Thu, 28 Jan 2016 06:52:08 +0000
Message-ID: <12585.c176018965@nixpkgs.nixlore.dev>
In-Reply-To: <12585@nixpkgs.nixlore.dev>
References: <12585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12585#issuecomment-176018965
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

> It's typically sufficient to add both into build inputs.

This is the atypical case. The buildEnv still links everything together. sdl2 and x11 are stored separately and linked, but the pkg-config still references them by their separate stores.

As shown above, an sdl2 application using the SDL_syswm.h depends on the x11 headers being somewhere. The sdl2 pkg-config can't depend on x11 (since it's optional), but prefixing both packages into the same location will work (but clearly isn't ideal).

Other distros do fine because the X11 headers are filed away in the same location as the SDL2 headers.
