From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox cannot access OpenGL with Nvidia Drivers as Normal User
Date: Sun, 19 Feb 2017 10:02:08 +0000
Message-ID: <22760.c280908462@nixpkgs.nixlore.dev>
In-Reply-To: <22760@nixpkgs.nixlore.dev>
References: <22760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22760#issuecomment-280908462
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the reason now, but I'm unsure how to proceed.

The core problem is that `LD_LIBRARY_PATH` is not supported in setuid wrappers, and that's by design -- otherwise one could run arbitrary code with elevated privileges. But this feature is a bit sledgehammer'y in that we can't even set `LD_LIBRARY_PATH` in setuid wrapper -- it'll still be ignored later by ld.so because `getuid() != geteuid()`. Effectively setuid programs can't use OpenGL now on NixOS.

Not sure how did this work before with VirtualBox. A quick specific workaround would be `virtualization.virtualbox.host.enableHardening = false`. Long-term we may want to use `/etc/ld-nix.so.conf` instead of `LD_LIBRARY_PATH` -- I have patches for this.

EDIT: `ld-nix.so.conf` won't actually help because its priority is lower than `DT_RUNPATH` (`--set-rpath` in `patchelf`) so the dynamic linker would prefer linked OpenGL libraries to system ones.
