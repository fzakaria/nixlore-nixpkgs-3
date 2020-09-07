From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Mon, 07 Sep 2020 11:54:34 +0000
Message-ID: <41165.rc484385080@nixpkgs.nixlore.dev>
In-Reply-To: <41165.rc479630041@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev> <41165.rc479630041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#discussion_r484385080
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/encode-video.c b/pkgs/applications/virtualization/qemu/encode-video.c
> @@ -0,0 +1,737 @@
> [...]
> +    switch (bpp) {
> +        case 2:
> +            for (int i = 0; i < len; ++i, data += bpp)
> +                *(uint16_t*)data = bswap_16(*(uint16_t*)data);
> +            break;
> +        case 4:
> +            for (int i = 0; i < len; ++i, data += bpp)
> +                *(uint32_t*)data = bswap_32(*(uint32_t*)data);

Why should it violate the strict aliasing rule? ~~The input type is `void`, so in theory the compiler should always treat it as compatible.~~ Actually, what I wrote is horseshit - it doesn't have anything to do with the type being `void`, but we're not aliasing anything here, the data is swapped in-place and even if the data would be any other type there still is no alias (or at least I fail to see one).

OTOH, if you're looking at it as being inlined (which it is), it *should* in theory result in aliasing... so I *guess* the compiler just doesn't warn about it. I'll try with different optimizations and see whether this actually is the case.

**Update:** I've [tested](https://gist.github.com/aszlig/5bbc7a0f5285072d5b9f119fb05d60d9) this against GCC and CLang with different optimization levels and also looked at the generated assembly, but I haven't found any optimization done based on the assumption that these objects are aliases of each other. Whereas testing with more obvious violation of strict aliasing I was able to run into weird (that is UB) optimization (and a warning from the compiler).

~~**Edit:** Also note, that this is C and not C++.~~
