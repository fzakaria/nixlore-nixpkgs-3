From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Numerous games crashing on 19.09 exclusively
Date: Fri, 20 Dec 2019 21:12:15 +0000
Message-ID: <75776.c568089604@nixpkgs.nixlore.dev>
In-Reply-To: <75776@nixpkgs.nixlore.dev>
References: <75776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75776#issuecomment-568089604
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you could leave me a message about what exactly in the logs made you realize this is a mesa problem

Sure, the first lines in the wine traceback shows that the crash happened inside `libvulkan_radeon.so`:

`0xf6d874c8 radv_builtin_cache_path.part+0x4f888() in libvulkan_radeon.so (0xf25042a0)`

This is a shared object in `mesa`. I know that because I worked on the mesa package some time ago.

Also the prefix of the function name `radv_` tells me it has something to do with radv, which is the Vulkan driver of AMD GPUs.
