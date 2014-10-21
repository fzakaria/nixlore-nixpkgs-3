From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to load driver: nouveau_dri.so
Date: Tue, 21 Oct 2014 08:14:18 +0000
Message-ID: <4606.c59893430@nixpkgs.nixlore.dev>
In-Reply-To: <4606@nixpkgs.nixlore.dev>
References: <4606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4606#issuecomment-59893430
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using nouveau drivers in your system for your desktop? Can you `ldd /run/opengl-driver/lib/dri/nouveau_dri.so`?

OpenGL is in a sorry state in this regard. Unfortunately, the userspace library depends heavily on the drivers. Nix applications get compiled against the generic mesa library. However at runtime, it depends on your driver.
In other words, it's hard to make OpenGL applications work correctly outside of NixOS. That's a general problem for any deployment, not only nix.
