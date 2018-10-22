From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.2 -> 18.2.3
Date: Mon, 22 Oct 2018 19:11:25 +0000
Message-ID: <48733.c431942882@nixpkgs.nixlore.dev>
In-Reply-To: <48733@nixpkgs.nixlore.dev>
References: <48733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48733#issuecomment-431942882
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 22 Oct 2018 18:11:04 +0000 (UTC), David McFarland <notifications@github.com> wrote:
> @dtzWill
>
> Yeah, I guess we all have a threshold for accepting a hash identity and for me it's somewhere between crc32 and sha256. :)

Haha yep.

>
> It looks like `disk_cache_get_function_identifier` is "only" used in:
>
> - nouveau
> - r600
> - radeonsi
>
> RADV/ANV actually seem properly merge the hash, e.g. https://gitlab.freedesktop.org/mesa/mesa/blob/master/src/amd/vulkan/radv_device.c#L60
>
> That sort of implies that it's on it's way out, and just left for compatibility with the timestamp method.  Given that, I probably wouldn't complain about it being 32-bit, but 8-bit is just asking for trouble.

Okay, agreed!

>
> It might be worth keeping our hash key patch until this gets resolved upstream.  Do you know if it has conflicts?

Yeah there are conflicts, don't know how painful:

> applying patch /nix/store/x57ng5ashm6whivib0rgryqqz1k7wndz-disk_cache-include-dri-driver-path-in-cache-key.patch
> patching file src/util/Makefile.am
> Hunk #1 succeeded at 35 (offset 5 lines).
> patching file src/util/disk_cache.c
> Hunk #1 FAILED at 388.
> Hunk #2 FAILED at 410.
> 2 out of 2 hunks FAILED -- saving rejects to file src/util/disk_cache.c.rej
> builder for '/nix/store/nnkr5q3jbdaq5jpw1bsambk3lxlj1dy7-mesa-noglu-18.2.3.drv' failed with exit code 1

>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/48733#issuecomment-431919857Non-text part: text/html
