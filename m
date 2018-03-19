From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Mon, 19 Mar 2018 21:39:58 +0000
Message-ID: <37369.c374389334@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-374389334
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because host and nixpkgs `libc`/`libstdc++` can be of different versions (which I completely forgot)

Ah, you're right. That's unfortunate. libcapsule seems to be half-finished and abandoned and I'm not particularly exited about the idea of finishing the work myself. It's not my itch. And I'd prefer non-NixOS users to simply use drivers built by nix anyway. I.e. the only non-pure thing nix-built binaries would use on non-NixOS would be the kernel.

Also, it's not like this PR solves the need for `LD_LIBRARY_PATH`/`LD_FALLBACK_PATH` on non-NixOS anyway because `driverLink` is NixOS-specific.

Hence, this PR and those other issues are separate issues. Hence, I'll proceed as planned before with my itches.

As to this PR, everything except ad1d918dc709a2e5f6ef51b2e8bbec7abc311654 LGTM (but I have not run it yet). We ship `nvidiaLegacy*` and old AMD drivers in nixpkgs (and I use them on some of my machines), hence those should be fixed before merging the patch, I think.

Also, `libGL`/`mesa_noglu` usage got really confusing with the `.stubs` thing, we just had the `mesa -> libGL` tree-wide rewrite, and now this PR does the reverse for some packages. (I think I understand why, but it got confusing for a second.) I think this needs some clear documentation somewhere near that `libGL` attr in `pkgs/top-level/all-packages.nix` that explains which attr to use when.
