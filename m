From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Sat, 05 Nov 2016 23:02:28 +0000
Message-ID: <19936.c258648084@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-258648084
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `/run/opengl-driver` is not actually pinned to the booted system.  It's linked in an activation script, which happens on system switch.  I also noticed, as an example, `/sys/module/firmware_class/parameters` gets updated on system switch to point to the new firmwares.

I feel like there are multiple levels at which problems could occur when updating, whether the icd is loaded from booted-system, current-system, or opengl-driver.

Just to be clear, I still think looking in all the XDG_CONFIG, and XDG_DATA dirs is a good idea for both layers and ICDs.  Layers, and ICDs without kernel dependencies could easily be installed either in the system or user environment.  Nobody has a problem with that part, right?

The question is should there be additional search paths, and if so, what they should be?

FWIW, the user space driver is not strictly coupled to the kernel module.  The AMDGPU-PRO user space will work reasonably well with linux-4.7 amdgpu, there are just some problems with fences in vulkan, etc.  It seems to be aware of the kernel capabilities and will print a warning at xorg startup.
