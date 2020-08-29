From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Sat, 29 Aug 2020 09:22:25 +0000
Message-ID: <41165.rc479630041@nixpkgs.nixlore.dev>
In-Reply-To: <41165.patch.725d2b08925c@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev> <41165.patch.725d2b08925c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#discussion_r479630041
X-GitHub-Login: tfc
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

isn't this code strict aliasing violation or did i miss that you turn that problem off with some compiler flags?
