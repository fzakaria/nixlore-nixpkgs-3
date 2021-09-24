From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GNOME 3 and Nvidia EGLStream
Date: Fri, 24 Sep 2021 18:37:59 +0000
Message-ID: <75131.c926843399@nixpkgs.nixlore.dev>
In-Reply-To: <75131@nixpkgs.nixlore.dev>
References: <75131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75131#issuecomment-926843399
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I filed this issue to see if we can patch `libEGL_nvidia.so` to look in the right place: https://github.com/NVIDIA/egl-wayland/issues/39

If we can't get it to look in `/run/opengl-driver/share/...` then we should probably just add the etc symlink in the nixos module so that this works correctly for end users out of the box.

I'll send an initial PR shortly and will update it in that egl-wayland issue gets a useful answer (or if there's another way to patch a closed source SO that I'm not thinking of).
