From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan applications no longer work
Date: Thu, 04 Apr 2019 12:43:52 +0000
Message-ID: <57770.c479881463@nixpkgs.nixlore.dev>
In-Reply-To: <57770@nixpkgs.nixlore.dev>
References: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770#issuecomment-479881463
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shirona I Think I have potentially found the cause of your issues in a comment on the PR that bumped the `mesa` and `llvm` versions.  Apparently `radv` leaves a shader cache in `~/.cache` around that doesn't get invalidated when the version bumps...

Could you try out the following steps and see if it fixes anything?:

> With the AMDGPU driver, I noticed that any program that used Vulkan was crashing for mysterious reasons due to the LLVM version bump, but after looking into it, it turns out this is due to an old file in ~/.cache named radv_builtin_shaders64
> 
> If you simply delete this file, or the 32 bit equivalent on 32-bit OSes, everything goes back to working as normal.
> 
> I'm not sure where to document this bug but I figured if I mention it here it will hopefully help any AMDGPU users who run into this issue

https://github.com/NixOS/nixpkgs/pull/56022#issuecomment-465531259
