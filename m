From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird graphical glitches
Date: Wed, 29 Apr 2020 13:02:27 +0000
Message-ID: <86212.c621189365@nixpkgs.nixlore.dev>
In-Reply-To: <86212@nixpkgs.nixlore.dev>
References: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-621189365
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking into bugs with mesa and Radeon I found a few reports of glitches similar to mine, which were resolved by downgrading (Some were also apparently fixed in v20) so thank you for giving me a promising lead!

Unfortunately, I wasn't able to make your code work as I got some patching errors:
```
applying patch /nix/store/2fm899chzqgdksawbd6f7zkala2kb5ir-missing-includes.patch
patching file src/gallium/winsys/svga/drm/vmw_screen.h
patching file src/gallium/state_trackers/nine/threadpool.h
Hunk #1 succeeded at 28 with fuzz 2 (offset 4 lines).
patching file src/util/rand_xor.c
patching file src/amd/vulkan/winsys/amdgpu/radv_amdgpu_winsys.h
Hunk #1 succeeded at 28 with fuzz 1.
applying patch /nix/store/jms62vn187lqyvifjgyd4i30zc3771wf-opencl-install-dir.patch
patching file src/gallium/targets/opencl/meson.build
Hunk #1 succeeded at 70 (offset 2 lines).
applying patch /nix/store/z7ljzakr5xjk2hwkbny96a6vz6slv86c-disk_cache-include-dri-driver-path-in-cache-key.patch
patching file meson_options.txt
Hunk #1 succeeded at 333 (offset -8 lines).
patching file src/util/disk_cache.c
Hunk #1 succeeded at 391 (offset -4 lines).
Hunk #2 succeeded at 415 (offset -4 lines).
patching file src/util/meson.build
Hunk #1 FAILED at 158.
1 out of 1 hunk FAILED -- saving rejects to file src/util/meson.build.rej
```

I also tried `19.2.7` with the same result. I also tried going back as far as `18.3.6` with the identical patching error.

Would you be kind enough to help me a bit further?

Edit:
Completely missed 
>but e.g. in this example I see that something with patches was changed in the meantime...

Still have no idea on what to do about this though.
