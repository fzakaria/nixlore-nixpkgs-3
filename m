From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Sun, 06 Nov 2016 01:25:52 +0000
Message-ID: <19936.c258653912@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-258653912
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like /run/opengl-driver is not actually pinned to the booted system. It's linked in an activation script, which happens on system switch.

That can't be right. I'm pretty sure existing proprietary drivers rely on being in sync. Can you share where you saw that?

> I also noticed, as an example, /sys/module/firmware_class/parameters gets updated on system switch to point to the new firmwares.

Doesn't that only get read on boot anyway?

> I feel like there are multiple levels at which problems could occur when updating, whether the icd is loaded from booted-system, current-system, or opengl-driver.

Loading the ICD _alone_ from booted-system should be fine, I think. I speculated that it might be nice to have support for layers that rely on internal details of the kernel module or ICD, which would require a dedicated path for ICD/kernel module sensitive things in general vs. just patching the loader to look in one more place for the ICD alone, but as far as I know no such layers currently exist, so perhaps it should not be a priority. If the ICD is loaded from the booted system and everything else is loaded from the current system, I don't see any problems. Am I missing something?

>  Nobody has a problem with [searching XDG paths], right?

Right, that part's obviously correct, IMO, to the point that it probably can and should be upstreamed, as you suggested in the PR.

> FWIW, the user space driver is not strictly coupled to the kernel module.

My understanding is that this is not usually the case, though perhaps I'm wrong. Certainly, if userspace components _can_ be tightly bound to a kernel module, then we must account for that for `nixos-rebuild switch` to be reliable.
