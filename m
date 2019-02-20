From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]mesa and x11 updates
Date: Wed, 20 Feb 2019 11:12:02 +0000
Message-ID: <56022.c465531259@nixpkgs.nixlore.dev>
In-Reply-To: <56022@nixpkgs.nixlore.dev>
References: <56022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56022#issuecomment-465531259
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM! LLVM being bumped to version 7 will also be necessary when we start packaging Mesa 19.0, so ti's good to do it now.

With the AMDGPU driver, I noticed that any program that used Vulkan was crashing for mysterious reasons due to the LLVM version bump, but after looking into it, it turns out this is due to an old file in ~/.cache named radv_builtin_shaders64

If you simply delete this file, or the 32 bit equivalent on 32-bit OSes, everything goes back to working as normal.

I'm not sure where to document this bug but I figured if I mention it here it will hopefully help any AMDGPU users who run into this issue
