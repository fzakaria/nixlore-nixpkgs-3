From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan applications no longer work
Date: Thu, 04 Apr 2019 14:33:53 +0000
Message-ID: <57770.c479922766@nixpkgs.nixlore.dev>
In-Reply-To: <57770@nixpkgs.nixlore.dev>
References: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770#issuecomment-479922766
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @shirona I Think I have potentially found the cause of your issues in a comment on the PR that bumped the `mesa` and `llvm` versions. Apparently `radv` leaves a shader cache in `~/.cache` around that doesn't get invalidated when the version bumps...
> 
> Could you try out the following steps and see if it fixes anything?:
> 
> > With the AMDGPU driver, I noticed that any program that used Vulkan was crashing for mysterious reasons due to the LLVM version bump, but after looking into it, it turns out this is due to an old file in ~/.cache named radv_builtin_shaders64
> > If you simply delete this file, or the 32 bit equivalent on 32-bit OSes, everything goes back to working as normal.
> > I'm not sure where to document this bug but I figured if I mention it here it will hopefully help any AMDGPU users who run into this issue
> 
> [#56022 (comment)](https://github.com/NixOS/nixpkgs/pull/56022#issuecomment-465531259)

Yes! That did work! Vulkan programs now run flawlessly with the `mesa`  18.3.4 `radv` drivers, or at least so it seems. I will run more extensive tests today, but at first glance, it seems it has worked.

For the record, and if someone finds this issue and has the same problem as me:
- In `~/.config`, I had `radv_builtin_shaders64`, `radv_builtin_shaders32`, `radv_builtin_shaders`, and `mesa_shader_cache/`. I don't know if `radv_builtin_shaders` and `mesa_shader_cache/`had to be deleted, but I just moved them all.
- If you are using some program like `firejail` with the `private-home` option, or anything that makes a certain directory be mounted as your home folder, remember to remove the files in that directory's `~/.config` as well. I know it sounds obvious, but it took me a while to recall I was running `steam` that way, so just in case, this should save you those seconds of frustration and confusion.

Will comment in some hours if there are any further issues, then I will close the issue. Many thanks for your help, @arianvp!
