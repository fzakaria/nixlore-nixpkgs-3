From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox nixos guest missing 3D acceleration
Date: Mon, 20 May 2019 17:49:49 +0000
Message-ID: <18457.c494086630@nixpkgs.nixlore.dev>
In-Reply-To: <18457@nixpkgs.nixlore.dev>
References: <18457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18457#issuecomment-494086630
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should get fixed by #60985.

I don't think so. The problem is that the 3D support in VirtualBox additions relies on programs loading `VBoxOGL.so` in place of `libGL.so`, it (presumably) doesn't play with `libglvnd`. The current additions package doesn't provide the symlinks from `libGL.so` to `VBoxOGL.so` which supposedly fix this issue. Actually, #60985 will make it a bit harder to get this working once `LD_LIBRARY_PATH` no longer contains `/run/opengl-driver/lib` (one could still set it manually though).

But since the Linux 3D support on VirtualBox has a questionable support status and is known to have issues, I would be reluctant to make it enabled automatically even if we support it.
